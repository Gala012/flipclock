import 'package:get/get.dart';
import '../../services/user_preferences.dart';
import '../../utils/index.dart';
class FocusFlipClockSettingsLogic extends GetxController {
  final _prefs = UserPreferences.to;
  final RxBool use24h = false.obs;
  final RxBool keepScreenOn = true.obs;
  final RxBool showQuote = true.obs;
  final RxString customQuote = ''.obs;
  static const quotes = [
    {'text': 'Focus on what matters today.', 'author': 'Anonymous'},
    {'text': 'The secret of getting ahead is getting started.', 'author': 'Mark Twain'},
    {'text': 'Progress, not perfection.', 'author': 'Anonymous'},
    {'text': 'Deep work creates real results.', 'author': 'Cal Newport'},
    {'text': 'Concentration is the secret of strength.', 'author': 'Ralph Waldo Emerson'},
    {'text': 'Every minute counts.', 'author': 'Anonymous'},
    {'text': 'Success is the sum of small efforts repeated.', 'author': 'Robert Collier'},
    {'text': 'Clarity comes through action.', 'author': 'Anonymous'},
    {'text': 'Small steps lead to big goals.', 'author': 'Anonymous'},
    {'text': 'Your future self is counting on you.', 'author': 'Anonymous'},
    {'text': 'Do less, achieve more.', 'author': 'Anonymous'},
    {'text': 'Focus is the new IQ.', 'author': 'Anonymous'},
    {'text': 'The secret: just begin.', 'author': 'Anonymous'},
    {'text': 'Consistency beats intensity.', 'author': 'James Clear'},
    {'text': 'Make today count.', 'author': 'Anonymous'},
    {'text': 'The way to get started is to quit talking and begin doing.', 'author': 'Walt Disney'},
    {'text': 'Don\'t watch the clock; do what it does. Keep going.', 'author': 'Sam Levenson'},
    {'text': 'The future depends on what you do today.', 'author': 'Mahatma Gandhi'},
    {'text': 'Quality is not an act, it is a habit.', 'author': 'Aristotle'},
    {'text': 'You miss 100% of the shots you don\'t take.', 'author': 'Wayne Gretzky'},
    {'text': 'The only way to do great work is to love what you do.', 'author': 'Steve Jobs'},
    {'text': 'Believe you can and you\'re halfway there.', 'author': 'Theodore Roosevelt'},
    {'text': 'It always seems impossible until it\'s done.', 'author': 'Nelson Mandela'},
    {'text': 'Action is the foundational key to all success.', 'author': 'Pablo Picasso'},
    {'text': 'Your time is limited, don\'t waste it.', 'author': 'Steve Jobs'},
    {'text': 'The harder you work, the luckier you get.', 'author': 'Gary Player'},
    {'text': 'Dream big, start small, act now.', 'author': 'Robin Sharma'},
    {'text': 'Don\'t count the days, make the days count.', 'author': 'Muhammad Ali'},
    {'text': 'Excellence is not a skill. It\'s an attitude.', 'author': 'Ralph Marston'},
    {'text': 'Today is a good day to try.', 'author': 'Anonymous'},
    {'text': 'Start where you are. Use what you have. Do what you can.', 'author': 'Arthur Ashe'},
    {'text': 'The best time to plant a tree was 20 years ago. The second best time is now.', 'author': 'Chinese Proverb'},
    {'text': 'You don\'t have to be great to start, but you have to start to be great.', 'author': 'Zig Ziglar'},
    {'text': 'Discipline is choosing between what you want now and what you want most.', 'author': 'Abraham Lincoln'},
    {'text': 'The mind is everything. What you think you become.', 'author': 'Buddha'},
    {'text': 'Either you run the day, or the day runs you.', 'author': 'Jim Rohn'},
    {'text': 'Productivity is never an accident.', 'author': 'Paul J. Meyer'},
    {'text': 'Focus on being productive instead of busy.', 'author': 'Tim Ferriss'},
    {'text': 'If you spend too much time thinking about a thing, you\'ll never get it done.', 'author': 'Bruce Lee'},
    {'text': 'Amateurs sit and wait for inspiration. The rest of us just get up and go to work.', 'author': 'Stephen King'},
    {'text': 'The difference between who you are and who you want to be is what you do.', 'author': 'Anonymous'},
    {'text': 'Don\'t be afraid to give up the good to go for the great.', 'author': 'John D. Rockefeller'},
    {'text': 'I find that the harder I work, the more luck I seem to have.', 'author': 'Thomas Jefferson'},
    {'text': 'Success is not final, failure is not fatal: it is the courage to continue that counts.', 'author': 'Winston Churchill'},
    {'text': 'The only limit to our realization of tomorrow is our doubts of today.', 'author': 'Franklin D. Roosevelt'},
    {'text': 'Do what you can, with what you have, where you are.', 'author': 'Theodore Roosevelt'},
    {'text': 'Everything you\'ve ever wanted is on the other side of fear.', 'author': 'George Addair'},
    {'text': 'Believe in yourself. You are braver than you think.', 'author': 'Anonymous'},
    {'text': 'Simplicity is the ultimate sophistication.', 'author': 'Leonardo da Vinci'},
    {'text': 'In the middle of difficulty lies opportunity.', 'author': 'Albert Einstein'},
  ];
  @override
  void onInit() {
    super.onInit();
    _loadSettings();
  }
  void _loadSettings() {
    use24h.value = _prefs.use24h;
    keepScreenOn.value = _prefs.keepScreenOn;
    showQuote.value = _prefs.showQuote;
    customQuote.value = _prefs.customQuote;
  }
  void onUse24hChanged(bool v) {
    use24h.value = v;
    _prefs.use24h = v;
  }
  void onKeepScreenOnChanged(bool v) {
    keepScreenOn.value = v;
    _prefs.keepScreenOn = v;
  }
  void onShowQuoteChanged(bool v) {
    showQuote.value = v;
    _prefs.showQuote = v;
  }
  void onSaveCustomQuote(String quote) {
    if (quote.isEmpty) {
      onClearCustomQuote();
      return;
    }
    customQuote.value = quote;
    _prefs.customQuote = quote;
    successToast('Custom quote saved');
  }
  void onClearCustomQuote() {
    customQuote.value = '';
    _prefs.customQuote = '';
    successToast('Cleared. Using daily quotes');
  }
  void onSelectQuote(String quote) {
    customQuote.value = quote;
    _prefs.customQuote = quote;
    successToast('Quote selected');
  }
  List<Map<String, String>> getQuotesList() {
    return quotes;
  }
}
