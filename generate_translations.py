import os
import json

base_dir = "assets/translations"

# New keys to add
new_translations = {
    "id": {
        "about_app_content": "HealthSelf adalah aplikasi pendamping kesehatan mental yang dirancang untuk membantu Anda memantau mood, membaca artikel kesejahteraan, dan berinteraksi dengan asisten AI yang empatik.\n\nVersi: 1.0.0\n© 2026 HealthSelf. All rights reserved.",
        "privacy_policy_content": "Kebijakan Privasi\n\nKami sangat menghargai privasi Anda. Semua data mood dan interaksi AI Anda disimpan secara lokal atau dienkripsi dengan aman. Kami tidak akan menjual data pribadi Anda kepada pihak ketiga.\n\nDengan menggunakan aplikasi ini, Anda setuju dengan pengumpulan data minimal untuk keperluan analitik aplikasi.",
        "terms_content": "Syarat & Ketentuan\n\n1. Penggunaan Aplikasi: Aplikasi ini ditujukan untuk tujuan edukasi dan pemantauan kesejahteraan pribadi, BUKAN sebagai pengganti saran medis profesional.\n\n2. Tanggung Jawab: Pengguna bertanggung jawab penuh atas tindakan yang diambil berdasarkan informasi di aplikasi ini.\n\n3. Perubahan Layanan: Kami berhak memperbarui atau mengubah aplikasi sewaktu-waktu tanpa pemberitahuan sebelumnya."
    },
    "en": {
        "about_app_content": "HealthSelf is a mental health companion app designed to help you track your mood, read wellness articles, and interact with an empathetic AI assistant.\n\nVersion: 1.0.0\n© 2026 HealthSelf. All rights reserved.",
        "privacy_policy_content": "Privacy Policy\n\nWe value your privacy. All your mood data and AI interactions are stored locally or securely encrypted. We will not sell your personal data to third parties.\n\nBy using this app, you agree to minimal data collection for app analytics purposes.",
        "terms_content": "Terms & Conditions\n\n1. App Usage: This app is intended for educational purposes and personal wellness tracking, NOT as a substitute for professional medical advice.\n\n2. Responsibility: Users are fully responsible for actions taken based on the information in this app.\n\n3. Service Changes: We reserve the right to update or modify the app at any time without prior notice."
    },
    "ar": {
        "about_app_content": "HealthSelf هو تطبيق مصاحب للصحة العقلية مصمم لمساعدتك على تتبع مزاجك وقراءة مقالات العافية والتفاعل مع مساعد ذكاء اصطناعي متعاطف.\n\nالإصدار: 1.0.0\n© 2026 HealthSelf. جميع الحقوق محفوظة.",
        "privacy_policy_content": "سياسة الخصوصية\n\nنحن نقدر خصوصيتك. يتم تخزين جميع بيانات حالتك المزاجية وتفاعلات الذكاء الاصطناعي محليًا أو يتم تشفيرها بشكل آمن. لن نبيع بياناتك الشخصية لأطراف ثالثة.\n\nباستخدام هذا التطبيق، فإنك توافق على الحد الأدنى من جمع البيانات لأغراض تحليلات التطبيق.",
        "terms_content": "الشروط والأحكام\n\n1. استخدام التطبيق: هذا التطبيق مخصص للأغراض التعليمية وتتبع العافية الشخصية، وليس كبديل للاستشارة الطبية المهنية.\n\n2. المسؤولية: يتحمل المستخدمون المسؤولية الكاملة عن الإجراءات المتخذة بناءً على المعلومات الواردة في هذا التطبيق.\n\n3. تغييرات الخدمة: نحتفظ بالحق في تحديث أو تعديل التطبيق في أي وقت دون إشعار مسبق."
    },
    "ja": {
        "about_app_content": "HealthSelfは、気分の追跡、ウェルネス記事の閲覧、共感的なAIアシスタントとの対話を支援するために設計されたメンタルヘルスコンパニオンアプリです。\n\nバージョン: 1.0.0\n© 2026 HealthSelf. All rights reserved.",
        "privacy_policy_content": "プライバシーポリシー\n\n私たちはあなたのプライバシーを尊重します。すべての気分データとAIの対話はローカルに保存されるか、安全に暗号化されます。個人データを第三者に販売することはありません。\n\nこのアプリを使用することにより、アプリ分析目的の最小限のデータ収集に同意したことになります。",
        "terms_content": "利用規約\n\n1. アプリの使用: このアプリは教育目的および個人のウェルネス追跡を目的としており、専門的な医学的アドバイスの代わりになるものではありません。\n\n2. 責任: ユーザーは、このアプリの情報に基づいて取られた行動について全責任を負います。\n\n3. サービスの変更: 当社は、事前の通知なしにいつでもアプリを更新または変更する権利を留保します。"
    },
    "ko": {
        "about_app_content": "HealthSelf는 기분을 추적하고 웰니스 기사를 읽으며 공감하는 AI 어시스턴트와 상호 작용할 수 있도록 설계된 정신 건강 동반자 앱입니다.\n\n버전: 1.0.0\n© 2026 HealthSelf. 모든 권리 보유.",
        "privacy_policy_content": "개인정보 보호정책\n\n우리는 귀하의 프라이버시를 소중하게 생각합니다. 모든 기분 데이터 및 AI 상호 작용은 로컬에 저장되거나 안전하게 암호화됩니다. 당사는 귀하의 개인 데이터를 제3자에게 판매하지 않습니다.\n\n이 앱을 사용함으로써 귀하는 앱 분석 목적의 최소한의 데이터 수집에 동의하게 됩니다.",
        "terms_content": "이용 약관\n\n1. 앱 사용: 이 앱은 교육 목적 및 개인 웰빙 추적을 위한 것이며 전문적인 의학적 조언을 대체하기 위한 것이 아닙니다.\n\n2. 책임: 사용자는 이 앱의 정보에 따라 취해진 조치에 대해 전적인 책임을 집니다.\n\n3. 서비스 변경: 당사는 사전 통지 없이 언제든지 앱을 업데이트하거나 수정할 권리를 보유합니다."
    },
    "es": {
        "about_app_content": "HealthSelf es una aplicación complementaria de salud mental diseñada para ayudarlo a rastrear su estado de ánimo, leer artículos de bienestar e interactuar con un asistente de inteligencia artificial empático.\n\nVersión: 1.0.0\n© 2026 HealthSelf. Todos los derechos reservados.",
        "privacy_policy_content": "Política de Privacidad\n\nValoramos su privacidad. Todos los datos de su estado de ánimo y las interacciones con la IA se almacenan localmente o se cifran de forma segura. No venderemos sus datos personales a terceros.\n\nAl usar esta aplicación, acepta la recopilación mínima de datos para fines de análisis de la aplicación.",
        "terms_content": "Términos y Condiciones\n\n1. Uso de la aplicación: esta aplicación está destinada a fines educativos y al seguimiento del bienestar personal, NO como un sustituto del consejo médico profesional.\n\n2. Responsabilidad: los usuarios son totalmente responsables de las acciones tomadas en base a la información de esta aplicación.\n\n3. Cambios en el servicio: nos reservamos el derecho de actualizar o modificar la aplicación en cualquier momento sin previo aviso."
    },
    "fr": {
        "about_app_content": "HealthSelf est une application de suivi de la santé mentale conçue pour vous aider à suivre votre humeur, lire des articles sur le bien-être et interagir avec un assistant IA empathique.\n\nVersion : 1.0.0\n© 2026 HealthSelf. Tous droits réservés.",
        "privacy_policy_content": "Politique de confidentialité\n\nNous accordons de l'importance à votre vie privée. Toutes vos données d'humeur et interactions avec l'IA sont stockées localement ou chiffrées en toute sécurité. Nous ne vendrons pas vos données personnelles à des tiers.\n\nEn utilisant cette application, vous acceptez la collecte minimale de données à des fins d'analyse de l'application.",
        "terms_content": "Conditions d'utilisation\n\n1. Utilisation de l'application : Cette application est destinée à des fins éducatives et au suivi du bien-être personnel, et NON à remplacer un avis médical professionnel.\n\n2. Responsabilité : Les utilisateurs sont entièrement responsables des actions entreprises sur la base des informations contenues dans cette application.\n\n3. Modifications du service : Nous nous réservons le droit de mettre à jour ou de modifier l'application à tout moment sans préavis."
    },
    "zh": {
        "about_app_content": "HealthSelf是一款心理健康伴侣应用程序，旨在帮助您追踪心情，阅读健康文章，并与富有同理心的AI助手互动。\n\n版本：1.0.0\n© 2026 HealthSelf. 保留所有权利。",
        "privacy_policy_content": "隐私政策\n\n我们重视您的隐私。您的所有心情数据和AI交互都存储在本地或经过安全加密。我们不会将您的个人数据出售给第三方。\n\n使用此应用程序即表示您同意为应用程序分析目的收集最少的数据。",
        "terms_content": "条款与条件\n\n1. 应用使用：此应用程序旨在用于教育目的和个人健康追踪，不能替代专业的医疗建议。\n\n2. 责任：用户对基于本应用程序中的信息采取的行动负全责。\n\n3. 服务更改：我们保留随时更新或修改应用程序的权利，恕不另行通知。"
    },
    "th": {
        "about_app_content": "HealthSelf เป็นแอปพลิเคชันคู่หูด้านสุขภาพจิตที่ออกแบบมาเพื่อช่วยคุณติดตามอารมณ์ อ่านบทความเพื่อสุขภาพ และโต้ตอบกับผู้ช่วย AI ที่มีความเห็นอกเห็นใจ\n\nเวอร์ชัน: 1.0.0\n© 2026 HealthSelf. สงวนลิขสิทธิ์",
        "privacy_policy_content": "นโยบายความเป็นส่วนตัว\n\nเราให้ความสำคัญกับความเป็นส่วนตัวของคุณ ข้อมูลอารมณ์และการโต้ตอบ AI ทั้งหมดของคุณจะถูกจัดเก็บไว้ในเครื่องหรือเข้ารหัสอย่างปลอดภัย เราจะไม่ขายข้อมูลส่วนบุคคลของคุณให้กับบุคคลที่สาม\n\nการใช้แอปนี้แสดงว่าคุณยินยอมให้มีการรวบรวมข้อมูลน้อยที่สุดเพื่อวัตถุประสงค์ในการวิเคราะห์แอป",
        "terms_content": "ข้อกำหนดและเงื่อนไข\n\n1. การใช้แอป: แอปนี้มีไว้เพื่อวัตถุประสงค์ทางการศึกษาและการติดตามสุขภาพส่วนบุคคล ไม่ใช่เพื่อทดแทนคำแนะนำทางการแพทย์จากผู้เชี่ยวชาญ\n\n2. ความรับผิดชอบ: ผู้ใช้ต้องรับผิดชอบอย่างเต็มที่ต่อการกระทำที่ดำเนินการตามข้อมูลในแอปนี้\n\n3. การเปลี่ยนแปลงบริการ: เราขอสงวนสิทธิ์ในการอัปเดตหรือแก้ไขแอปเมื่อใดก็ได้โดยไม่ต้องแจ้งให้ทราบล่วงหน้า"
    },
    "ru": {
        "about_app_content": "HealthSelf — это приложение-компаньон для психического здоровья, разработанное, чтобы помочь вам отслеживать свое настроение, читать статьи о здоровье и общаться с чутким ИИ-ассистентом.\n\nВерсия: 1.0.0\n© 2026 HealthSelf. Все права защищены.",
        "privacy_policy_content": "Политика конфиденциальности\n\nМы ценим вашу конфиденциальность. Все ваши данные о настроении и взаимодействиях с ИИ хранятся локально или надежно зашифрованы. Мы не будем продавать ваши личные данные третьим лицам.\n\nИспользуя это приложение, вы соглашаетесь на минимальный сбор данных для аналитики приложения.",
        "terms_content": "Условия использования\n\n1. Использование приложения: Это приложение предназначено для образовательных целей и личного отслеживания самочувствия, а НЕ в качестве замены профессиональной медицинской консультации.\n\n2. Ответственность: Пользователи несут полную ответственность за действия, предпринятые на основе информации в этом приложении.\n\n3. Изменения в сервисе: Мы оставляем за собой право обновлять или изменять приложение в любое время без предварительного уведомления."
    }
}

for lang in new_translations.keys():
    file_path = os.path.join(base_dir, f"{lang}.json")
    with open(file_path, "r", encoding="utf-8") as f:
        data = json.load(f)
    
    for key, val in new_translations[lang].items():
        data[key] = val
        
    with open(file_path, "w", encoding="utf-8") as f:
        json.dump(data, f, ensure_ascii=False, indent=4)
        
print("Successfully appended info texts.")
