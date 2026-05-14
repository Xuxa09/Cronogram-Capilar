A capillary routine (often called a hair care routine) is a structured way to take care of your hair regularly so it stays healthy, strong, and looks good. It’s especially popular in places like Brazil, where people talk a lot about customized routines for different hair types (straight, wavy, curly, coily, etc.).

🧴 What a capillary routine includes

A good routine usually combines a few key steps:

1. Cleansing

Washing your hair with shampoo to remove dirt, oil, and product buildup.

Frequency depends on your hair type (oily hair → more often, dry hair → less often).
2. Conditioning

Using conditioner after shampoo to hydrate and detangle the hair.

3. Treatment (the most important part)

This is where routines become more personalized. The most common system is the hair schedule (in Brazil called cronograma capilar), which rotates between:

Hydration (Hidratação) → replaces water in the hair
(e.g., aloe vera, panthenol, glycerin)
Nutrition (Nutrição) → restores oils and lipids
(e.g., coconut oil, argan oil)
Reconstruction (Reconstrução) → rebuilds hair structure with proteins
(e.g., keratin, collagen)
4. Finishing / Styling

Products like leave-in conditioners, creams, or gels to shape and protect the hair.

🔁 Example of a weekly routine

For someone washing 3x per week:

Monday → Hydration
Wednesday → Nutrition
Friday → Hydration
Reconstruction is usually done every 10–15 days (not too often, or it can make hair stiff).
🧠 Why it matters

Hair gets damaged by things like:

Heat (blow dryers, straighteners)
Chemicals (bleach, dye)
Sun exposure
Pollution

A capillary routine helps:

Reduce breakage
Improve shine and softness
Support growth (indirectly, by keeping hair healthy)
⚠️ Important tips
There’s no “one-size-fits-all” routine
Overdoing protein (reconstruction) can harm your hair
You need to adjust based on how your hair responds

You must make a capillary schedule app. 

In this app you:

1st: Create a questionnaire for the user and use it to generate a personalized capillary routine schedule
2nd: Add reminders to the user's calendar for hair treatments
3rd: In the app, create a tutorial for each procedure of capillary routine

- Hair washing
- Deep conditioning
- Protein treatment
- Moisturizing mask
- Scalp treatment
- Hair trimming 

🧠 1. Core Idea (Define your MVP first)

Before coding, be strict about scope. Your first version (MVP) should do only this:

👉 User answers a questionnaire → app generates a personalized hair routine

That’s it. No social features, no AI chat, no complexity yet.

🧩 2. Main Features (MVP)
📋 Questionnaire

Collect the minimum data needed to personalize:

Hair type (straight, wavy, curly, coily)
Hair condition:
Dry / normal / oily
Damaged? (yes/no)
Chemically treated? (bleach, dye, straightening)
Main goal:
Hydration
Growth
Repair damage
Reduce frizz
Wash frequency (times per week)

👉 Keep it under 8–10 questions max

⚙️ Routine Generator (your core logic)

This is the “brain” of your app.

Instead of AI at first, use a rule-based system:

Example logic:

IF damaged = true → increase reconstruction frequency
IF dry = true → prioritize hydration + nutrition
IF oily = true → reduce heavy oils (nutrition)
IF chemically treated → add reconstruction every 7–10 days

Then generate something like:

Day	Treatment
Monday	Hydration
Wednesday	Nutrition
Friday	Hydration
Next Monday	Reconstruction
📅 Routine Display
Show a weekly schedule
Simple UI (calendar or list)
Highlight “today’s routine”
🔔 Reminders (optional but valuable)
Notifications: “Today is Hydration day 💧”
🏗️ 3. Tech Stack (based on your background)

Since you already use Flutter:

📱 Frontend
Flutter (you already master this)
State management:
👉 Start simple: Provider or Riverpod
💾 Storage

Start local first:

SharedPreferences (you already use it)
Or upgrade to Hive (better structured)

Later:

Firebase (for sync/login)
🧠 4. Data Model (important for clean architecture)

You’re trying to improve code organization—this is a great opportunity.

Example models:
class UserProfile {
  String hairType;
  String scalpType;
  bool isDamaged;
  bool isChemicallyTreated;
  String goal;
  int washFrequency;
}

class RoutineDay {
  DateTime date;
  String treatment; // hydration, nutrition, reconstruction
}

class CapillaryRoutine {
  List<RoutineDay> days;
}
🧮 5. Routine Algorithm (simple version)

Start deterministic.

Step 1: Define base schedule
If wash 3x/week → 3 slots
If wash 4x/week → 4 slots
Step 2: Assign weights

Example:

Hydration = base (always frequent)
Nutrition = medium
Reconstruction = rare
Step 3: Adjust based on answers
Condition	Change
Damaged hair	+ reconstruction
Dry hair	+ hydration, + nutrition
Oily hair	- nutrition
Chemically treated	reconstruction every 7–10 days
Step 4: Generate sequence

Example output:

Week 1:
Mon → Hydration
Wed → Nutrition
Fri → Hydration

Week 2:
Mon → Reconstruction
Wed → Hydration
Fri → Nutrition
🧱 6. App Architecture (important for your growth)

Since you said your code is messy, use this project to improve:

👉 Suggested structure:

lib/
 ├── features/
 │    ├── questionnaire/
 │    ├── routine/
 │
 ├── models/
 ├── services/
 │    ├── routine_generator_service.dart
 │
 ├── repositories/
 ├── ui/
 ├── core/

👉 Separate:

UI
Logic (routine generator)
Data
🎨 7. UX Ideas (this will make your app stand out)
Progress bar in questionnaire
Friendly language (not technical)
Emojis/icons:
💧 Hydration
🥥 Nutrition
💪 Reconstruction
“Today’s routine” card on home screen
🚀 8. Future Features (after MVP)

Don’t build now, but plan:

📸 Hair progress photos
🧴 Product recommendations
🤖 AI-based personalization (later)
📊 Routine effectiveness tracking
☁️ Cloud sync (Firebase)
