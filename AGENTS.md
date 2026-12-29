# تعليمات الوكلاء (Antigravity / T3 Code و Hermes)

> **النطاق:** تنطبق هذه القاعدة على **Antigravity (T3 Code)** و**Hermes**.

## الذاكرة المرجعية
- المرجع الواحد والوحيد للقرارات والقواعد هو **Second Brain** في Notion:
  - الصفحة الرئيسية: `https://app.notion.com/p/441723f96c11814bb966f00990f7cb92`
  - `Rules`: `https://app.notion.com/p/441723f96c1181c5b16dd6d4faaae9cc`
  - `Skills`: `https://app.notion.com/p/441723f96c1181d8bdcedfe02a8d2107`
  - `Inbox`: `https://app.notion.com/p/441723f96c1181699f24d4cae9d41077`
- قبل أي مهمة مهمة أو سؤال يخص المشاريع أو القرارات: اقرأ `Rules` و`Skills` من **Second Brain** والتزم بها.
- لا تُنشئ ذاكرة منفصلة في T3 Code. أي تعديل في `Second Brain` يُوقَّع باسم الوكيل، ولا تُحفظ أي أسرار أو مفاتيح فيه.

## توجيه الموديلات حسب المهمة (Antigravity / T3 Code و Hermes)
- المهام السريعة جداً والأسئلة المباشرة: نفّذها مباشرة بدون تفويض.
- عند تفويض المهام عبر `delegate_task`:
  - **بحث، قراءة ملفات، تلخيص، مهام بسيطة:** `antigravity / gemini-helium` (`thought_level: low` أو `medium`).
  - **تنفيذ كود يومي وتعديلات متوسطة:** `codex / gpt-6.1-terra` أو `codex / gpt-6.2-sol` (`reasoningEffort: medium`).
  - **تفكير عميق، معمارية، تصحيح أعطال صعبة، مراجعة كود حساسة:** `codex / gpt-6.3-astra` (`reasoningEffort: medium` كحد أقصى) أو `antigravity / gemini-helium` (`thought_level: high` أو `xhigh`).
  - عند تفعيل `claudeAgent` لاحقاً، يمكن إضافته للتوزيع.
