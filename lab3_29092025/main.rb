require 'digest'
require 'json'
require 'csv'
require 'find'

# ======== Конфігурація ========
ROOT_DIR = "./scan_here" # каталог для сканування
IGNORE_DIRS = []         # масив каталогів для ігнорування

# ======== 1. Збір файлів ========
def gather_files(root, ignore_dirs=[])
  files = []
  Find.find(root) do |path|
    next if ignore_dirs.any? { |d| path.start_with?(d) }
    files << { path: path, size: File.size(path) } if File.file?(path)
  end
  files
end

# ======== 2. Групування за розміром ========
def group_by_size(files)
  files.group_by { |f| f[:size] }.select { |size, arr| arr.size > 1 }
end

# ======== 3. Побайтна перевірка ========
def confirm_duplicates(groups)
  duplicates = []

  groups.each do |size, files|
    hash_map = {}
    files.each do |f|
      sha = Digest::SHA256.file(f[:path]).hexdigest
      hash_map[sha] ||= []
      hash_map[sha] << f[:path]
    end
    hash_map.each do |hash, paths|
      next if paths.size < 2
      duplicates << {
        size_bytes: size,
        saved_if_dedup_bytes: size * (paths.size - 1),
        files: paths
      }
    end
  end

  duplicates
end

# ======== 4. Генерація звіту ========
def save_report(duplicates, scanned_files)
  # JSON
  File.write("duplicates.json", JSON.pretty_generate({ scanned_files: scanned_files, groups: duplicates }))
  
  # CSV
  CSV.open("duplicates.csv", "w") do |csv|
    csv << ["size_bytes", "saved_if_dedup_bytes", "file_paths"]
    duplicates.each do |group|
      csv << [group[:size_bytes], group[:saved_if_dedup_bytes], group[:files].join("; ")]
    end
  end
end

# ======== 5. Виконання ========
files = gather_files(ROOT_DIR, IGNORE_DIRS)
grouped = group_by_size(files)
dupes = confirm_duplicates(grouped)
save_report(dupes, files.size)

puts "Сканування завершено. Перевірено #{files.size} файлів. Дублікатів знайдено: #{dupes.size} груп."
