import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import '../theme/app_typography.dart';
import '../widgets/app_widgets.dart';

/// Exemplo: Home do gerenciador de tarefas aplicando o design system
class TaskHomeScreen extends StatefulWidget {
  const TaskHomeScreen({super.key});

  @override
  State<TaskHomeScreen> createState() => _TaskHomeScreenState();
}

class _TaskHomeScreenState extends State<TaskHomeScreen> {
  int _navIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ── App Bar ──────────────────────────────────────────────────────
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding, AppSpacing.lg,
                AppSpacing.screenPadding, 0,
              ),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    // Logo / ação principal
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.lime,
                        shape: BoxShape.circle,
                        boxShadow: AppShadows.limeGlow,
                      ),
                      child: const Icon(Icons.bolt, color: Color(0xFF0A1200), size: 22),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    const Spacer(),
                    RoundIconButton(
                      icon: Icons.tune_rounded,
                      onTap: () {},
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    RoundIconButton(
                      icon: Icons.notifications_none_rounded,
                      hasBadge: true,
                      onTap: () {},
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    // Avatar
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.bgTertiaryDark,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.lime.withOpacity(0.4),
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.person_rounded,
                        size: 22,
                        color: AppColors.textSecondaryDark,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Heading ──────────────────────────────────────────────────────
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding, AppSpacing.xxl,
                AppSpacing.screenPadding, 0,
              ),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Minhas Tarefas',
                      style: AppTypography.headingXL.copyWith(color: primary),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Você tem 7 tarefas para hoje',
                      style: AppTypography.bodyMedium.copyWith(color: secondary),
                    ),
                  ],
                ),
              ),
            ),

            // ── Métricas ROI ─────────────────────────────────────────────────
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding, AppSpacing.xxl,
                AppSpacing.screenPadding, 0,
              ),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Resumo',
                      style: AppTypography.headingMedium.copyWith(color: primary),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    MetricCard(
                      value: '12h',
                      label: 'Tempo estimado restante',
                      background: AppColors.lime,
                      valueColor: const Color(0xFF0A1200),
                      icon: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: const Color(0xFF0A1200).withOpacity(0.15),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.timer_outlined,
                          size: 18,
                          color: Color(0xFF0A1200),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Expanded(
                          child: MetricCard(
                            value: '23',
                            label: 'Tarefas concluídas',
                            icon: const Icon(
                              Icons.check_circle_outline_rounded,
                              size: 20,
                              color: AppColors.textSecondaryDark,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: MetricCard(
                            value: '7',
                            label: 'Em progresso',
                            icon: const Icon(
                              Icons.pending_outlined,
                              size: 20,
                              color: AppColors.textSecondaryDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // ── Gráfico ──────────────────────────────────────────────────────
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding, AppSpacing.xxl,
                AppSpacing.screenPadding, 0,
              ),
              sliver: SliverToBoxAdapter(
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.bgSecondaryDark
                        : AppColors.bgSecondaryLight,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            '+47%',
                            style: AppTypography.displayMedium.copyWith(
                              color: primary,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          const StatBadge(
                            label: '+12 esta semana',
                            positive: true,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      SimpleBarChart(
                        activeIndex: 2,
                        activeTooltip: '18 tarefas',
                        bars:   const [0.4, 0.65, 0.9, 0.55, 0.7],
                        labels: const ['Seg', 'Ter', 'Qua', 'Qui', 'Sex'],
                        height: 140,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ── Lista de tarefas ─────────────────────────────────────────────
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding, AppSpacing.xxl,
                AppSpacing.screenPadding, 0,
              ),
              sliver: SliverToBoxAdapter(
                child: SectionHeader(
                  title: 'Tarefas de hoje',
                  badgeCount: 7,
                ),
              ),
            ),

            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding, AppSpacing.md,
                AppSpacing.screenPadding, 0,
              ),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, i) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: _TaskItem(
                      title: _tasks[i]['title']!,
                      subtitle: _tasks[i]['subtitle']!,
                      tag: _tasks[i]['tag']!,
                      done: i < 2,
                    ),
                  ),
                  childCount: _tasks.length,
                ),
              ),
            ),

            // ── Chips de filtro ──────────────────────────────────────────────
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding, AppSpacing.xxl,
                AppSpacing.screenPadding, 0,
              ),
              sliver: SliverToBoxAdapter(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      PromptChip(label: 'Todas',  isActive: true),
                      const SizedBox(width: AppSpacing.sm),
                      PromptChip(label: 'Urgente'),
                      const SizedBox(width: AppSpacing.sm),
                      PromptChip(label: 'Hoje'),
                      const SizedBox(width: AppSpacing.sm),
                      PromptChip(label: 'Esta semana'),
                    ],
                  ),
                ),
              ),
            ),

            // ── Bottom padding ───────────────────────────────────────────────
            const SliverPadding(
              padding: EdgeInsets.only(bottom: 100),
            ),
          ],
        ),
      ),

      // ── FAB ─────────────────────────────────────────────────────────────────
      floatingActionButton: LimeButton(
        label: 'Nova Tarefa',
        icon: Icons.add_rounded,
        onTap: () {},
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // ── Bottom Nav ───────────────────────────────────────────────────────────
      bottomNavigationBar: _BottomNav(
        currentIndex: _navIndex,
        onTap: (i) => setState(() => _navIndex = i),
      ),
    );
  }

  static const _tasks = [
    {'title': 'Revisar proposta do cliente', 'subtitle': 'Design · 14:00', 'tag': 'Urgente'},
    {'title': 'Reunião de sprint planning',  'subtitle': 'Dev · 10:00',    'tag': 'Reunião'},
    {'title': 'Entregar relatório mensal',   'subtitle': 'Gestão · 17:00', 'tag': 'Relatório'},
    {'title': 'Atualizar documentação API',  'subtitle': 'Dev · sem prazo','tag': 'Dev'},
    {'title': 'Feedback de UX da versão 2',  'subtitle': 'Design · 16:00', 'tag': 'Design'},
  ];
}

// ── _TaskItem ─────────────────────────────────────────────────────────────────
class _TaskItem extends StatelessWidget {
  const _TaskItem({
    required this.title,
    required this.subtitle,
    required this.tag,
    this.done = false,
  });

  final String title;
  final String subtitle;
  final String tag;
  final bool done;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: isDark ? AppColors.bgSecondaryDark : AppColors.bgSecondaryLight,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: [
          // Checkbox
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: done ? AppColors.lime : Colors.transparent,
              shape: BoxShape.circle,
              border: done
                  ? null
                  : Border.all(
                      color: isDark
                          ? AppColors.borderDark
                          : AppColors.borderLight,
                      width: 1.5,
                    ),
            ),
            child: done
                ? const Icon(Icons.check_rounded, size: 14, color: Color(0xFF0A1200))
                : null,
          ),
          const SizedBox(width: AppSpacing.md),
          // Conteúdo
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.bodyLarge.copyWith(
                    color: done ? secondary : primary,
                    decoration: done ? TextDecoration.lineThrough : null,
                    decorationColor: secondary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: AppTypography.bodySmall.copyWith(color: secondary),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          // Tag
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: isDark ? AppColors.bgTertiaryDark : AppColors.bgTertiaryLight,
              borderRadius: BorderRadius.circular(AppRadius.full),
            ),
            child: Text(
              tag,
              style: AppTypography.labelSmall.copyWith(color: secondary),
            ),
          ),
        ],
      ),
    );
  }
}

// ── _BottomNav ────────────────────────────────────────────────────────────────
class _BottomNav extends StatelessWidget {
  const _BottomNav({required this.currentIndex, required this.onTap});

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: isDark ? AppColors.bgPrimaryDark : AppColors.bgPrimaryLight,
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(icon: Icons.grid_view_rounded,     index: 0, current: currentIndex, onTap: onTap),
          _NavItem(icon: Icons.storage_rounded,        index: 1, current: currentIndex, onTap: onTap),
          const SizedBox(width: 80), // espaço para FAB
          _NavItem(icon: Icons.book_outlined,          index: 2, current: currentIndex, onTap: onTap),
          _NavItem(icon: Icons.chat_bubble_outline_rounded, index: 3, current: currentIndex, onTap: onTap),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.index,
    required this.current,
    required this.onTap,
  });

  final IconData icon;
  final int index;
  final int current;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final isActive = index == current;

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 48,
        height: 48,
        child: Center(
          child: Icon(
            icon,
            size: 24,
            color: isActive ? AppColors.textPrimaryDark : AppColors.iconInactive,
          ),
        ),
      ),
    );
  }
}
