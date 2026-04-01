import 'package:flutter/material.dart';
import '../views/activity/ac.dart';
import '../views/aibodyanalysis/ai.dart';
import '../views/aicalorieestimator/ai.dart';
import '../views/aidietplangenerator/diet.dart';
import '../views/aifoodscanner/ai.dart';
import '../views/aihealthchat/ai.dart';
import '../views/aimealplanner/ai.dart';
import '../views/ainutritionanalyzer/ai.dart';
import '../views/airecipegenerator/ai.dart';
import '../views/analytics/an.dart';
import '../views/balancenutrition/b.dart';
import '../views/bmicalculator/bmi.dart';
import '../views/bodymeasurements/b.dart';
import '../views/calendarscreen/c.dart';
import '../views/caloriegoals/c.dart';
import '../views/calories/c.dart';
import '../views/caloriestracker/c.dart';
import '../views/dailyfoodlog/d.dart';
import '../views/dailymealplans/d.dart';
import '../views/dailynutrition/d.dart';
import '../views/dailystats/d.dart';
import '../views/diary/d.dart';
import '../views/dietplans/d.dart';
import '../views/habittracker/h.dart';
import '../views/healthreports/h.dart';
import '../views/healthscore/h.dart';
import '../views/history/h.dart';
import '../views/insight/ins.dart';
import '../views/macrotracker/m.dart';
import '../views/mealplans/m.dart';
import '../views/mealreminder/m.dart';
import '../views/mealshedule/m.dart';
import '../views/mealtimer/m.dart';
import '../views/micronutrients/m.dart';
import '../views/mymeals/m.dart';
import '../views/nutritiongoals/n.dart';
import '../views/nutritions/n.dart';
import '../views/progress/pr.dart';
import '../views/recipes/rec.dart';
import '../views/reports/rep.dart';
import '../views/scaning/sc.dart';
import '../views/sleeptracker/slp.dart';
import '../views/stepcounter/st.dart';
import '../views/streaktracker/str.dart';
import '../views/summary/sum.dart';
import '../views/todaynutrition/tod.dart';
import '../views/watertracker/w.dart';
import '../views/weeklysummary/w.dart';
import '../views/weighttracker/w.dart';
import '../views/workout/w.dart';
import '../views/workouttracker/w.dart';

class DrawerWidget extends StatefulWidget {
  const DrawerWidget({super.key});

  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  String selectedMenuItem = 'Homepage';

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 60),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      padding: const EdgeInsets.only(left: 20, right: 5, top: 10),
      child: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(40),
              child: Image.network(
                'https://randomuser.me/api/portraits/men/11.jpg',
              ),
            ),
            title: const Text('Hey!', style: TextStyle()),
            subtitle: const Text('James Powell'),
          ),
          const SizedBox(height: 10.0),

          buildMenuItem(
            title: "HealthScore",
            icon: Icons.health_and_safety_outlined,
            onTap: () => navigateTo(const HealthScoreDashboardScreen()),
          ),
          buildMenuItem(
            title: "HabitTracker",
            icon: Icons.check_circle_outline,
            onTap: () => navigateTo(const HabitDashboardScreen()),
          ),
          buildMenuItem(
            title: "Diary",
            icon: Icons.menu_book_outlined,
            onTap: () => navigateTo(const DiaryScreen()),
          ),
          buildMenuItem(
            title: "Micronutrients",
            icon: Icons.science_outlined,
            onTap: () => navigateTo(const MicronutrientsScreen()),
          ),
          buildMenuItem(
            title: "NutritionGoals",
            icon: Icons.flag_outlined,
            onTap: () => navigateTo(const NutritionGoalsDashboard()),
          ),
          buildMenuItem(
            title: "WaterTracker",
            icon: Icons.water_drop_outlined,
            onTap: () => navigateTo(const WaterTrackerDashboard()),
          ),
          buildMenuItem(
            title: "DailyMealPlan",
            icon: Icons.restaurant_menu_outlined,
            onTap: () => navigateTo(const DailyMealPlanScreen()),
          ),
          buildMenuItem(
            title: "Insight",
            icon: Icons.insights_outlined,
            onTap: () => navigateTo(const InsightScreenqaa()),
          ),
          buildMenuItem(
            title: "MealPlan",
            icon: Icons.fastfood_outlined,
            onTap: () => navigateTo(const MealPlanScreenqaaa()),
          ),
          buildMenuItem(
            title: "MealSchedule",
            icon: Icons.schedule_outlined,
            onTap: () => navigateTo(const MealScheduleScreenqaa()),
          ),
          buildMenuItem(
            title: "MyMeals",
            icon: Icons.lunch_dining_outlined,
            onTap: () => navigateTo(const MyMealsScreen()),
          ),
          buildMenuItem(
            title: "DailyNutritions",
            icon: Icons.monitor_heart_outlined,
            onTap: () => navigateTo(const DailyNutritionsScreen()),
          ),
          buildMenuItem(
            title: "BalancesNutrition",
            icon: Icons.balance_outlined,
            onTap: () => navigateTo(BalancesNutritionScreen()),
          ),
          buildMenuItem(
            title: "Calendar",
            icon: Icons.calendar_month_outlined,
            onTap: () => navigateTo(CalendarScreenwqqaaaa()),
          ),
          buildMenuItem(
            title: "CalorieGoal",
            icon: Icons.track_changes_outlined,
            onTap: () => navigateTo(CalorieGoalScreen()),
          ),
          buildMenuItem(
            title: "Calories",
            icon: Icons.local_fire_department_outlined,
            onTap: () => navigateTo(const CaloriesScreen()),
          ),
          buildMenuItem(
            title: "RecipeList",
            icon: Icons.receipt_long_outlined,
            onTap: () => navigateTo(const RecipeListttttScreen()),
          ),
          buildMenuItem(
            title: "Reports",
            icon: Icons.description_outlined,
            onTap: () => navigateTo(ReportScreenqaaa()),
          ),
          buildMenuItem(
            title: "Scanning",
            icon: Icons.qr_code_scanner_outlined,
            onTap: () => navigateTo(const ScanningScreen()),
          ),
          buildMenuItem(
            title: "Activity",
            icon: Icons.directions_run_outlined,
            onTap: () => navigateTo(const ActtiviittyScreen()),
          ),
          buildMenuItem(
            title: "WeeklySummary",
            icon: Icons.view_week_outlined,
            onTap: () => navigateTo(const WeeklySummaryDashboard()),
          ),

// AI Features
          buildMenuItem(
            title: "AIFoodRecognition",
            icon: Icons.camera_alt_outlined,
            onTap: () => navigateTo(const AIFoodRecognitionScreen()),
          ),
          buildMenuItem(
            title: "AIDietPlan",
            icon: Icons.auto_awesome_outlined,
            onTap: () => navigateTo(const AIDietPlanScreen()),
          ),
          buildMenuItem(
            title: "AICalorieEstimator",
            icon: Icons.calculate_outlined,
            onTap: () => navigateTo(const AICalorieEstimatorScreen()),
          ),
          buildMenuItem(
            title: "AIHealthChat",
            icon: Icons.chat_bubble_outline,
            onTap: () => navigateTo(const AIHealthChatScreen()),
          ),
          buildMenuItem(
            title: "AIBodyAnalysis",
            icon: Icons.accessibility_new_outlined,
            onTap: () => navigateTo(const AIBodyAnalysisScreen()),
          ),
          buildMenuItem(
            title: "AIMealPlanner",
            icon: Icons.psychology_outlined,
            onTap: () => navigateTo(const AIMealPlannerScreen()),
          ),
          buildMenuItem(
            title: "AINutritionAnalyzer",
            icon: Icons.analytics_outlined,
            onTap: () => navigateTo(const AINutritionAnalyzerScreen()),
          ),
          buildMenuItem(
            title: "AIRecipeGenerator",
            icon: Icons.auto_fix_high_outlined,
            onTap: () => navigateTo(const AIRecipeGeneratorScreen()),
          ),

          buildMenuItem(
            title: "MealTimer",
            icon: Icons.timer_outlined,
            onTap: () => navigateTo(const MealTimerDashboardScreen()),
          ),
          buildMenuItem(
            title: "Streak",
            icon: Icons.local_fire_department,
            onTap: () => navigateTo(const StreakDashboardScreen()),
          ),
          buildMenuItem(
            title: "DietPlans",
            icon: Icons.list_alt_outlined,
            onTap: () => navigateTo(const DietPlansDashboard()),
          ),
          buildMenuItem(
            title: "BodyMeasurements",
            icon: Icons.straighten_outlined,
            onTap: () => navigateTo(const BodyMeasurementsDashboardScreen()),
          ),
          buildMenuItem(
            title: "DailyFoodLog",
            icon: Icons.note_alt_outlined,
            onTap: () => navigateTo(const DailyFoodLogDashboard()),
          ),
          buildMenuItem(
            title: "MacroTracker",
            icon: Icons.pie_chart_outline,
            onTap: () => navigateTo(const MacroTrackerDashboard()),
          ),
          buildMenuItem(
            title: "HealthReports",
            icon: Icons.folder_open_outlined,
            onTap: () => navigateTo(const HealthReportsScreen()),
          ),
          buildMenuItem(
            title: "WorkoutTracker",
            icon: Icons.fitness_center_outlined,
            onTap: () => navigateTo(const WorkoutTrackerScreen()),
          ),
          buildMenuItem(
            title: "StepCounter",
            icon: Icons.directions_walk_outlined,
            onTap: () => navigateTo(const StepCounterDashboard()),
          ),
          buildMenuItem(
            title: "MealReminder",
            icon: Icons.notifications_active_outlined,
            onTap: () => navigateTo(const MealReminderScreen()),
          ),
          buildMenuItem(
            title: "SleepTracker",
            icon: Icons.nightlight_outlined,
            onTap: () => navigateTo(const SleepTrackerDashboard()),
          ),
          buildMenuItem(
            title: "WeightTracker",
            icon: Icons.monitor_weight_outlined,
            onTap: () => navigateTo(const WeightTrackerDashboard()),
          ),
          buildMenuItem(
            title: "BmiCalculator",
            icon: Icons.calculate_outlined,
            onTap: () => navigateTo(const BmiCalculatorScreen()),
          ),
          buildMenuItem(
            title: "Analytics",
            icon: Icons.bar_chart_outlined,
            onTap: () => navigateTo(AnalyticsScreenqqqqa()),
          ),
          buildMenuItem(
            title: "CaloriesTracker",
            icon: Icons.local_fire_department_outlined,
            onTap: () => navigateTo(CaloriesTrackerScreen()),
          ),
          buildMenuItem(
            title: "DailyStats",
            icon: Icons.insert_chart_outlined,
            onTap: () => navigateTo(const DailyStatsScreen()),
          ),
          buildMenuItem(
            title: "History",
            icon: Icons.history_outlined,
            onTap: () => navigateTo(HistoryScreenqaaa()),
          ),
          buildMenuItem(
            title: "Nutritions",
            icon: Icons.eco_outlined,
            onTap: () => navigateTo(const NutritionsScoreScreen()),
          ),
          buildMenuItem(
            title: "Progress",
            icon: Icons.trending_up_outlined,
            onTap: () => navigateTo(const ProgressScreenqwee()),
          ),
          buildMenuItem(
            title: "Summary",
            icon: Icons.summarize_outlined,
            onTap: () => navigateTo(const SummaryScreenqa()),
          ),
          buildMenuItem(
            title: "TodayNutrition",
            icon: Icons.today_outlined,
            onTap: () => navigateTo(TodayNutritionOverviewScreen()),
          ),
          buildMenuItem(
            title: "Workout",
            icon: Icons.fitness_center,
            onTap: () => navigateTo(WorkoutScreenw()),
          ),

          // buildMenuItem(
          //   title: "Meditation",
          //   icon: Icons.self_improvement_outlined,
          //   onTap: () => navigateTo(const MeditationHomeScreen()),
          // ),
          //
          // buildMenuItem(
          //   title: "MoodCalendar",
          //   icon: Icons.calendar_month_outlined,
          //   onTap: () => navigateTo(const MoodCalendarScreen()),
          // ),
          //
          // buildMenuItem(
          //   title: "MoodDashboard",
          //   icon: Icons.space_dashboard_outlined,
          //   onTap: () => navigateTo(const MoodDashboardScreen()),
          // ),
          //
          // buildMenuItem(
          //   title: "MoodMonitor",
          //   icon: Icons.monitor_heart_outlined,
          //   onTap: () => navigateTo(const ScheduleScreenmshs()),
          // ),
          //
          // buildMenuItem(
          //   title: "MoodPattern",
          //   icon: Icons.pattern_outlined,
          //   onTap: () => navigateTo(const MoodPatternScreen()),
          // ),
          //
          // buildMenuItem(
          //   title: "MoodSummary",
          //   icon: Icons.summarize,
          //   onTap: () => navigateTo(const MoodSummaryScreen()),
          // ),
          //
          // buildMenuItem(
          //   title: "MoodTrends",
          //   icon: Icons.trending_up_outlined,
          //   onTap: () => navigateTo(const MoodTrendsScreen()),
          // ),
          //
          // buildMenuItem(
          //   title: "Mood Calendar",
          //   icon: Icons.event_outlined,
          //   onTap: () => navigateTo(const Notes()),
          // ),
          //
          // buildMenuItem(
          //   title: "Records",
          //   icon: Icons.folder_open_outlined,
          //   onTap: () => navigateTo(const MentryLaunchScreen()),
          // ),
          //
          // buildMenuItem(
          //   title: "SelfJournal",
          //   icon: Icons.edit_note_outlined,
          //   onTap: () => navigateTo(SelfJournalScreen()),
          // ),
          //
          // buildMenuItem(
          //   title: "Gratitude",
          //   icon: Icons.volunteer_activism_outlined,
          //   onTap: () => navigateTo(const GratitudeDashboardScreen()),
          // ),
          //
          // buildMenuItem(
          //   title: "Affirmations",
          //   icon: Icons.record_voice_over_outlined,
          //   onTap: () => navigateTo(const AffirmationsDashboardScreen()),
          // ),
          //
          // buildMenuItem(
          //   title: "VisionBoard",
          //   icon: Icons.visibility_outlined,
          //   onTap: () => navigateTo(const VisionBoardDashboardScreen()),
          // ),
          //
          // buildMenuItem(
          //   title: "FocusTimer",
          //   icon: Icons.timer_outlined,
          //   onTap: () => navigateTo(FocusTimerDashboardScreen()),
          // ),
          //
          // buildMenuItem(
          //   title: "BehaviorAnalysis",
          //   icon: Icons.psychology_alt_outlined,
          //   onTap: () => navigateTo(const BehaviorAnalysisDashboardScreen()),
          // ),
          //
          // buildMenuItem(
          //   title: "MoodCorrelation",
          //   icon: Icons.device_hub_outlined,
          //   onTap: () => navigateTo(const MoodCorrelationDashboardScreen()),
          // ),
          //
          // buildMenuItem(
          //   title: "StressIndex",
          //   icon: Icons.warning_amber_outlined,
          //   onTap: () => navigateTo(StressIndexScreen()),
          // ),
          //
          // buildMenuItem(
          //   title: "EnergyTracker",
          //   icon: Icons.battery_charging_full_outlined,
          //   onTap: () => navigateTo(const EnergyTrackerScreen()),
          // ),
          //
          // buildMenuItem(
          //   title: "WaterTracker",
          //   icon: Icons.water_drop_outlined,
          //   onTap: () => navigateTo(const WaterTrackerScreen()),
          // ),
          //
          // buildMenuItem(
          //   title: "NutritionLog",
          //   icon: Icons.restaurant_outlined,
          //   onTap: () => navigateTo(NutritionLogScreen()),
          // ),
          //
          // buildMenuItem(
          //   title: "BreathingCenter",
          //   icon: Icons.air_outlined,
          //   onTap: () => navigateTo(const BreathingCenterScreen()),
          // ),
          //
          // buildMenuItem(
          //   title: "AIMoodSupportBot",
          //   icon: Icons.smart_toy_outlined,
          //   onTap: () => navigateTo(const MoodSupportCompanion()),
          // ),
          //
          // buildMenuItem(
          //   title: "AnxietyReliefBot",
          //   icon: Icons.support_agent_outlined,
          //   onTap: () => navigateTo(const AnxietyReliefCoach()),
          // ),
          //
          // buildMenuItem(
          //   title: "AIGratitudeBuilder",
          //   icon: Icons.auto_awesome_outlined,
          //   onTap: () => navigateTo(const GratitudeBuilderBot()),
          // ),
          //
          // buildMenuItem(
          //   title: "AIMotivationBot",
          //   icon: Icons.rocket_launch_outlined,
          //   onTap: () => navigateTo(const ProductivityMotivationBot()),
          // ),
          //
          // buildMenuItem(
          //   title: "AISleepBot",
          //   icon: Icons.bedtime_outlined,
          //   onTap: () => navigateTo(const SleepImprovementAssistant()),
          // ),
          //
          // buildMenuItem(
          //   title: "AIMoodCorrBot",
          //   icon: Icons.hub_outlined,
          //   onTap: () => navigateTo(const MoodCorrelationBot()),
          // ),
          //
          // buildMenuItem(
          //   title: "AIMoodTherapist",
          //   icon: Icons.psychology_outlined,
          //   onTap: () => navigateTo(const AIMoodTherapist()),
          // ),
          //
          // buildMenuItem(
          //   title: "AIFaceEmotionBot",
          //   icon: Icons.face_outlined,
          //   onTap: () => navigateTo(const FacialEmotionDetector()),
          // ),
          //
          // buildMenuItem(
          //   title: "AISelfieMood",
          //   icon: Icons.camera_alt_outlined,
          //   onTap: () => navigateTo(const SelfieMoodJournal()),
          // ),
          //
          // buildMenuItem(
          //   title: "AIBodyPostureBot",
          //   icon: Icons.accessibility_new_outlined,
          //   onTap: () => navigateTo(const BodyPostureAnalyzer()),
          // ),
          //
          // buildMenuItem(
          //   title: "AIEnvMoodScan",
          //   icon: Icons.landscape_outlined,
          //   onTap: () => navigateTo(const EnvironmentMoodScanner()),
          // ),
          const SizedBox(height: 10),
          const Divider(thickness: 1),
          ListTile(
            onTap: () {},
            leading: const Icon(
              Icons.logout,
              color: Colors.redAccent,
              size: 20,
            ),
            title: const Text(
              "Logout",
              style: TextStyle(
                fontSize: 16,
                color: Colors.redAccent,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildMenuItem({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    bool isSelected = title == selectedMenuItem;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      margin: const EdgeInsets.only(right: 30, top: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: isSelected ? Colors.green : null,
      ),
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedMenuItem = title;
          });
          onTap();
        },
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: isSelected ? Colors.white : Colors.black,
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                color: isSelected ? Colors.white : Colors.black,
              ),
            ),
            const Spacer(),
            Icon(
              Icons.navigate_next,
              size: 20,
              color: isSelected ? Colors.white : Colors.black,
            ),
          ],
        ),
      ),
    );
  }

  void navigateTo(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }
}
