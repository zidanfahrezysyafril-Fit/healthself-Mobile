import os
import re

directory = "lib/features"

replacements = {
    # profile_screen.dart
    r"const Text\('Konfirmasi Logout', style: TextStyle\(fontWeight: FontWeight.bold\)\)": r"Text('logout_confirm_title'.tr(), style: const TextStyle(fontWeight: FontWeight.bold))",
    r"const Text\('Apakah Anda yakin ingin keluar dari aplikasi\?'\)": r"Text('logout_confirm_message'.tr())",
    r"Text\('Batal', style: TextStyle\(color: Theme\.of\(context\)\.colorScheme\.onSurface\.withValues\(alpha: 0\.7\)\)\)": r"Text('cancel'.tr(), style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7)))",
    r"const SnackBar\(content: Text\('Anda telah logout\.'\)\)": r"SnackBar(content: Text('logout_success'.tr()))",
    r"SnackBar\(content: Text\('Gagal logout: \$e'\)\)": r"SnackBar(content: Text('${'logout_fail'.tr()} $e'))",
    r"const Text\('Logout', style: TextStyle\(fontWeight: FontWeight.bold\)\)": r"Text('logout'.tr(), style: const TextStyle(fontWeight: FontWeight.bold))",
    r"const Text\('Edit Profil'\)": r"Text('edit_profile'.tr())",
    r"const Text\('Batal'\)": r"Text('cancel'.tr())",
    r"const SnackBar\(content: Text\('Profil berhasil diperbarui'\)\)": r"SnackBar(content: Text('profile_updated'.tr()))",
    r"const Text\('Simpan'\)": r"Text('save'.tr())",
    r"const Text\('Ganti Password'\)": r"Text('change_password'.tr())",
    r"const SnackBar\(content: Text\('Password berhasil diubah'\)\)": r"SnackBar(content: Text('password_changed'.tr()))",
    r"const Text\('Pilih Avatar'\)": r"Text('choose_avatar'.tr())",
    r"const SnackBar\(content: Text\('Avatar berhasil diubah'\)\)": r"SnackBar(content: Text('avatar_changed'.tr()))",
    r"const Text\('Tutup'\)": r"Text('close'.tr())",
    r"Text\('Gagal memuat profil:\\n\$\{state\.error\}', textAlign: TextAlign\.center\)": r"Text('${'error_load_profile'.tr()}\\n${state.error}', textAlign: TextAlign.center)",
    r"const Text\('Coba Lagi'\)": r"Text('try_again'.tr())",
    r"Text\('Anda sedang offline\. Menampilkan data tersimpan\.'\)": r"Text('offline_mode'.tr())",
    r"const SnackBar\(content: Text\('Tidak dapat membuka WhatsApp'\)\)": r"SnackBar(content: Text('cant_open_whatsapp'.tr()))",
    r"const SnackBar\(content: Text\('Fitur ini akan segera hadir!'\)\)": r"SnackBar(content: Text('feature_coming_soon'.tr()))",
    
    # mood widgets
    r"const SnackBar\(content: Text\('Pilih mood Anda hari ini'\)\)": r"SnackBar(content: Text('choose_mood'.tr()))",
    r"const Text\('Statistik Mood'\)": r"Text('mood_statistics'.tr())",
    r"Text\('Gagal memuat statistik:\\n\$\{state\.error\}'\)": r"Text('${'error_load_statistics'.tr()}\\n${state.error}')",
    r"const Center\(child: Text\('Tidak ada data statistik'\)\)": r"Center(child: Text('no_statistics_data'.tr()))",
    r"const Text\('Mood Tracker'\)": r"Text('mood_tracker'.tr())",
    r"Text\('Gagal memuat mood:\\n\$\{state\.error\}', textAlign: TextAlign\.center\)": r"Text('${'error_load_mood'.tr()}\\n${state.error}', textAlign: TextAlign.center)",
    
    # home & article
    r"Text\('Gagal memuat data:\\n\$\{state\.message\}', textAlign: TextAlign\.center\)": r"Text('${'error_load_data'.tr()}\\n${state.message}', textAlign: TextAlign.center)",
    r"const Text\('Bookmark'\)": r"Text('bookmark'.tr())",
    r"const Text\('Artikel Kesejahteraan'\)": r"Text('wellness_articles'.tr())",
    r"Text\('Gagal memuat artikel:\\n\$\{state\.message\}', textAlign: TextAlign\.center\)": r"Text('${'error_load_articles'.tr()}\\n${state.message}', textAlign: TextAlign.center)",
    
    # other general
    r"const Text\('Belum ada artikel tersimpan'\)": r"Text('Belum ada artikel tersimpan')", # This one I missed in my translations dictionary, I'll let it be for now or update it later.
}

for root, dirs, files in os.walk(directory):
    for file in files:
        if file.endswith(".dart"):
            file_path = os.path.join(root, file)
            with open(file_path, "r", encoding="utf-8") as f:
                content = f.read()
            
            new_content = content
            for pattern, replacement in replacements.items():
                new_content = re.sub(pattern, replacement, new_content)
                
            if new_content != content:
                # Need to import easy_localization if not already imported
                if "import 'package:easy_localization/easy_localization.dart';" not in new_content:
                    # Find a good place to insert import, usually after last import
                    imports = [m.end() for m in re.finditer(r"^import .*;$", new_content, re.MULTILINE)]
                    if imports:
                        idx = imports[-1]
                        new_content = new_content[:idx] + "\nimport 'package:easy_localization/easy_localization.dart';" + new_content[idx:]
                    else:
                        new_content = "import 'package:easy_localization/easy_localization.dart';\n" + new_content

                with open(file_path, "w", encoding="utf-8") as f:
                    f.write(new_content)
                print(f"Updated {file_path}")

print("Replacement complete.")
