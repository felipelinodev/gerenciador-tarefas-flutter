import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import '../theme/app_typography.dart';
import '../widgets/app_widgets.dart';
import '../models/task_model.dart';
import '../services/auth_service.dart';
import '../services/task_service.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final _authService = AuthService();
  final _taskService = TaskService();
  late DateTime _selectedDate;
  late DateTime _today;
  late ScrollController _calendarScrollController;
  late AnimationController _fabAnimController;
  late Animation<double> _fabScaleAnim;

  @override
  void initState() {
    super.initState();
    _today = DateTime.now();
    _selectedDate = DateTime(_today.year, _today.month, _today.day);
    _calendarScrollController = ScrollController();

    _fabAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fabScaleAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _fabAnimController, curve: Curves.elasticOut),
    );
    _fabAnimController.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToSelectedDate();
    });
  }

  @override
  void dispose() {
    _calendarScrollController.dispose();
    _fabAnimController.dispose();
    super.dispose();
  }

  void _scrollToSelectedDate() {
    final dayIndex = _selectedDate.day - 1;
    final scrollOffset = (dayIndex * 72.0) - 100;
    if (_calendarScrollController.hasClients) {
      _calendarScrollController.animateTo(
        scrollOffset.clamp(0, _calendarScrollController.position.maxScrollExtent),
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
      );
    }
  }

  int _daysInMonth(int year, int month) {
    return DateTime(year, month + 1, 0).day;
  }

  String _monthName(int month) {
    const months = [
      '', 'Janeiro', 'Fevereiro', 'Março', 'Abril', 'Maio', 'Junho',
      'Julho', 'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro',
    ];
    return months[month];
  }

  String _weekdayName(int weekday) {
    const days = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];
    return days[weekday - 1];
  }

  void _showAddTaskDialog() {
    final controller = TextEditingController();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary =
        isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondary =
        isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: isDark
            ? AppColors.bgSecondaryDark
            : AppColors.bgSecondaryLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.lime.withAlpha(30),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.add_task_rounded,
                      color: AppColors.lime,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      'Nova Tarefa',
                      style: AppTypography.headingMedium.copyWith(
                        color: primary,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.of(ctx).pop(),
                    child: Icon(
                      Icons.close_rounded,
                      color: secondary,
                      size: 22,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Para ${_selectedDate.day} de ${_monthName(_selectedDate.month)}',
                style: AppTypography.bodySmall.copyWith(color: secondary),
              ),
              const SizedBox(height: AppSpacing.xl),
              TextField(
                controller: controller,
                autofocus: true,
                style: AppTypography.bodyLarge.copyWith(color: primary),
                decoration: InputDecoration(
                  hintText: 'Qual tarefa deseja adicionar?',
                  prefixIcon: Icon(
                    Icons.edit_outlined,
                    color: secondary,
                    size: 20,
                  ),
                ),
                onSubmitted: (value) {
                  if (value.trim().isNotEmpty) {
                    setState(() {
                      _taskService.addTask(value, _selectedDate);
                    });
                    Navigator.of(ctx).pop();
                  }
                },
              ),
              const SizedBox(height: AppSpacing.xl),
              GestureDetector(
                onTap: () {
                  if (controller.text.trim().isNotEmpty) {
                    setState(() {
                      _taskService.addTask(controller.text, _selectedDate);
                    });
                    Navigator.of(ctx).pop();
                  }
                },
                child: Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(vertical: AppSpacing.md + 2),
                  decoration: BoxDecoration(
                    color: AppColors.lime,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                    boxShadow: AppShadows.limeGlow,
                  ),
                  child: Center(
                    child: Text(
                      'Adicionar Tarefa',
                      style: AppTypography.labelMedium.copyWith(
                        color: const Color(0xFF0A1200),
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDeleteConfirmation(TaskModel task) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary =
        isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondary =
        isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: isDark
            ? AppColors.bgSecondaryDark
            : AppColors.bgSecondaryLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.negative.withAlpha(25),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.delete_outline_rounded,
                  color: AppColors.negative,
                  size: 26,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'Remover tarefa?',
                style: AppTypography.headingMedium.copyWith(color: primary),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                '"${task.title}"',
                style: AppTypography.bodyMedium.copyWith(color: secondary),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppSpacing.xxl),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.of(ctx).pop(),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.md),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.bgTertiaryDark
                              : AppColors.bgTertiaryLight,
                          borderRadius:
                              BorderRadius.circular(AppRadius.full),
                        ),
                        child: Center(
                          child: Text(
                            'Cancelar',
                            style: AppTypography.labelMedium.copyWith(
                              color: secondary,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _taskService.removeTask(task.id);
                        });
                        Navigator.of(ctx).pop();
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.md),
                        decoration: BoxDecoration(
                          color: AppColors.negative,
                          borderRadius:
                              BorderRadius.circular(AppRadius.full),
                        ),
                        child: Center(
                          child: Text(
                            'Remover',
                            style: AppTypography.labelMedium.copyWith(
                              color: Colors.white,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _logout() {
    _authService.logout();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  void _previousMonth() {
    setState(() {
      _selectedDate = DateTime(_selectedDate.year, _selectedDate.month - 1, 1);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToSelectedDate());
  }

  void _nextMonth() {
    setState(() {
      _selectedDate = DateTime(_selectedDate.year, _selectedDate.month + 1, 1);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToSelectedDate());
  }

  Future<void> _selectDateFromPicker() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.dark(
              primary: AppColors.lime,
              onPrimary: const Color(0xFF0A1200),
              surface: AppColors.bgSecondaryDark,
              onSurface: AppColors.textPrimaryDark,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToSelectedDate());
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary =
        isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondary =
        isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    final tasks = _taskService.getTasksByDate(_selectedDate);
    final totalTasks = _taskService.getTotalTasksForDate(_selectedDate);
    final completedTasks = _taskService.getCompletedTasksForDate(_selectedDate);
    final pendingTasks = totalTasks - completedTasks;
    final userName = _authService.currentUser?.name ?? 'Usuário';

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding, AppSpacing.lg,
                AppSpacing.screenPadding, 0,
              ),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    // Logo
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.lime.withAlpha(40),
                            blurRadius: 16,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          'assets/images/logo.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Olá, $userName! 👋',
                          style: AppTypography.headingSmall.copyWith(
                            color: primary,
                          ),
                        ),
                        Text(
                          'Faça Mesmo!',
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.lime,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    RoundIconButton(
                      icon: Icons.logout_rounded,
                      onTap: _logout,
                    ),
                  ],
                ),
              ),
            ),

            // Month Title
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding, AppSpacing.xxl,
                AppSpacing.screenPadding, 0,
              ),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: _selectDateFromPicker,
                      child: Row(
                        children: [
                          Text(
                            '${_monthName(_selectedDate.month)} ${_selectedDate.year}',
                            style: AppTypography.headingXL.copyWith(color: primary),
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: AppColors.lime,
                            size: 24,
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.lime,
                        borderRadius: BorderRadius.circular(AppRadius.full),
                      ),
                      child: Text(
                        '$totalTasks tarefas',
                        style: AppTypography.labelSmall.copyWith(
                          color: AppColors.positiveText,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    RoundIconButton(
                      icon: Icons.chevron_left_rounded,
                      size: 36,
                      onTap: _previousMonth,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    RoundIconButton(
                      icon: Icons.chevron_right_rounded,
                      size: 36,
                      onTap: _nextMonth,
                    ),
                  ],
                ),
              ),
            ),

            // Calendar Strip
            SliverPadding(
              padding: const EdgeInsets.only(top: AppSpacing.lg),
              sliver: SliverToBoxAdapter(
                child: SizedBox(
                  height: 90,
                  child: ListView.builder(
                    controller: _calendarScrollController,
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.screenPadding),
                    itemCount:
                        _daysInMonth(_selectedDate.year, _selectedDate.month),
                    itemBuilder: (context, index) {
                      final day = DateTime(
                        _selectedDate.year,
                        _selectedDate.month,
                        index + 1,
                      );
                      final isSelected = day.day == _selectedDate.day;
                      final isToday = day.year == _today.year &&
                          day.month == _today.month &&
                          day.day == _today.day;
                      final hasTasks =
                          _taskService.getTotalTasksForDate(day) > 0;

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedDate = DateTime(
                              day.year, day.month, day.day,
                            );
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeOutCubic,
                          width: 60,
                          margin: const EdgeInsets.only(right: AppSpacing.sm),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.lime
                                : (isDark
                                    ? AppColors.bgSecondaryDark
                                    : AppColors.bgSecondaryLight),
                            borderRadius:
                                BorderRadius.circular(AppRadius.lg),
                            border: isToday && !isSelected
                                ? Border.all(
                                    color: AppColors.lime.withAlpha(100),
                                    width: 1.5,
                                  )
                                : null,
                            boxShadow: isSelected ? AppShadows.limeGlow : null,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                _weekdayName(day.weekday),
                                style: AppTypography.labelSmall.copyWith(
                                  color: isSelected
                                      ? const Color(0xFF0A1200)
                                      : secondary,
                                  fontSize: 10,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${day.day}',
                                style: AppTypography.numberLarge.copyWith(
                                  color: isSelected
                                      ? const Color(0xFF0A1200)
                                      : primary,
                                  fontSize: 22,
                                ),
                              ),
                              const SizedBox(height: 4),
                              if (hasTasks)
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? const Color(0xFF0A1200)
                                        : AppColors.lime,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            // Stats Row
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding, AppSpacing.xl,
                AppSpacing.screenPadding, 0,
              ),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        decoration: BoxDecoration(
                          color: AppColors.lime,
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: const Color(0xFF0A1200).withAlpha(25),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.pending_actions_rounded,
                                size: 18,
                                color: Color(0xFF0A1200),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '$pendingTasks',
                                  style: AppTypography.numberLarge.copyWith(
                                    color: const Color(0xFF0A1200),
                                  ),
                                ),
                                Text(
                                  'Pendentes',
                                  style: AppTypography.bodySmall.copyWith(
                                    color: const Color(0xFF0A1200)
                                        .withAlpha(150),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.bgSecondaryDark
                              : AppColors.bgSecondaryLight,
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: AppColors.lime.withAlpha(25),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.check_circle_outline_rounded,
                                size: 18,
                                color: AppColors.lime,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '$completedTasks',
                                  style:
                                      AppTypography.numberLarge.copyWith(
                                    color: primary,
                                  ),
                                ),
                                Text(
                                  'Concluídas',
                                  style: AppTypography.bodySmall.copyWith(
                                    color: secondary,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Task List Header
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding, AppSpacing.xxl,
                AppSpacing.screenPadding, 0,
              ),
              sliver: SliverToBoxAdapter(
                child: SectionHeader(
                  title: 'Tarefas do dia',
                  badgeCount: totalTasks > 0 ? totalTasks : null,
                ),
              ),
            ),

            // Task List
            if (tasks.isEmpty)
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding, AppSpacing.xxl,
                  AppSpacing.screenPadding, 0,
                ),
                sliver: SliverToBoxAdapter(
                  child: Container(
                    padding: const EdgeInsets.all(AppSpacing.xxxl),
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.bgSecondaryDark
                          : AppColors.bgSecondaryLight,
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                      border: Border.all(
                        color: isDark
                            ? AppColors.borderDark
                            : AppColors.borderLight,
                        width: 0.5,
                      ),
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: AppColors.lime.withAlpha(20),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.event_note_rounded,
                            color: AppColors.lime.withAlpha(150),
                            size: 28,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        Text(
                          'Nenhuma tarefa',
                          style: AppTypography.headingSmall
                              .copyWith(color: primary),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'Toque em + para adicionar uma nova tarefa',
                          style: AppTypography.bodySmall
                              .copyWith(color: secondary),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding, AppSpacing.md,
                  AppSpacing.screenPadding, 0,
                ),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, i) => Padding(
                      padding:
                          const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: _TaskItemWidget(
                        task: tasks[i],
                        onToggle: () {
                          setState(() {
                            _taskService.toggleComplete(tasks[i].id);
                          });
                        },
                        onDelete: () => _showDeleteConfirmation(tasks[i]),
                      ),
                    ),
                    childCount: tasks.length,
                  ),
                ),
              ),

            // Bottom padding
            const SliverPadding(
              padding: EdgeInsets.only(bottom: 100),
            ),
          ],
        ),
      ),

      // FAB
      floatingActionButton: ScaleTransition(
        scale: _fabScaleAnim,
        child: LimeButton(
          label: 'Nova Tarefa',
          icon: Icons.add_rounded,
          onTap: _showAddTaskDialog,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

class _TaskItemWidget extends StatelessWidget {
  const _TaskItemWidget({
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  final TaskModel task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary =
        isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondary =
        isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: isDark ? AppColors.bgSecondaryDark : AppColors.bgSecondaryLight,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: task.isCompleted
            ? null
            : Border.all(
                color: isDark
                    ? AppColors.borderDark
                    : AppColors.borderLight,
                width: 0.3,
              ),
      ),
      child: Row(
        children: [
          // Checkbox
          GestureDetector(
            onTap: onToggle,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: task.isCompleted ? AppColors.lime : Colors.transparent,
                shape: BoxShape.circle,
                border: task.isCompleted
                    ? null
                    : Border.all(
                        color: isDark
                            ? AppColors.borderDark
                            : AppColors.borderLight,
                        width: 2,
                      ),
                boxShadow: task.isCompleted
                    ? [
                        BoxShadow(
                          color: AppColors.lime.withAlpha(60),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              child: task.isCompleted
                  ? const Icon(Icons.check_rounded,
                      size: 16, color: Color(0xFF0A1200))
                  : null,
            ),
          ),
          const SizedBox(width: AppSpacing.md),

          // Title
          Expanded(
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 300),
              style: AppTypography.bodyLarge.copyWith(
                color: task.isCompleted
                    ? secondary.withAlpha(130)
                    : primary,
                decoration:
                    task.isCompleted ? TextDecoration.lineThrough : null,
                decorationColor: secondary.withAlpha(130),
              ),
              child: Text(
                task.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),

          // Status tag
          if (task.isCompleted)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.lime.withAlpha(20),
                borderRadius: BorderRadius.circular(AppRadius.full),
              ),
              child: Text(
                'Feita',
                style: AppTypography.labelSmall.copyWith(
                  color: AppColors.lime,
                ),
              ),
            )
          else
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.bgTertiaryDark
                    : AppColors.bgTertiaryLight,
                borderRadius: BorderRadius.circular(AppRadius.full),
              ),
              child: Text(
                'Pendente',
                style: AppTypography.labelSmall.copyWith(
                  color: secondary,
                ),
              ),
            ),
          const SizedBox(width: AppSpacing.sm),

          // Delete button
          GestureDetector(
            onTap: onDelete,
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.negative.withAlpha(15),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.delete_outline_rounded,
                size: 16,
                color: AppColors.negative.withAlpha(180),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
