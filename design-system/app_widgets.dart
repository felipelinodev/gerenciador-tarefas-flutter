import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import '../theme/app_typography.dart';

// ── MetricCard ────────────────────────────────────────────────────────────────
/// Card de métrica grande: "86h", "$196k", "+360%"
/// Usado na tela principal e nas estatísticas
class MetricCard extends StatelessWidget {
  const MetricCard({
    super.key,
    required this.value,
    required this.label,
    this.icon,
    this.background,
    this.valueColor,
    this.onTap,
  });

  final String value;
  final String label;
  final Widget? icon;
  final Color? background;
  final Color? valueColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = background ??
        (isDark ? AppColors.bgSecondaryDark : AppColors.bgSecondaryLight);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.xl),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    value,
                    style: AppTypography.displayLarge.copyWith(
                      color: valueColor ??
                          (isDark
                              ? AppColors.textPrimaryDark
                              : AppColors.textPrimaryLight),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    label,
                    style: AppTypography.bodyMedium.copyWith(
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                    ),
                  ),
                ],
              ),
            ),
            if (icon != null) ...[
              const SizedBox(width: AppSpacing.md),
              icon!,
            ],
          ],
        ),
      ),
    );
  }
}

// ── StatBadge ─────────────────────────────────────────────────────────────────
/// Badge colorido inline: "+3.0%" em verde, "-2.6%" em vermelho
class StatBadge extends StatelessWidget {
  const StatBadge({
    super.key,
    required this.label,
    this.positive = true,
  });

  final String label;
  final bool positive;

  @override
  Widget build(BuildContext context) {
    final bg   = positive ? AppColors.lime          : AppColors.negative.withOpacity(0.2);
    final text = positive ? AppColors.positiveText  : AppColors.negative;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color:        bg,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Text(
        label,
        style: AppTypography.labelSmall.copyWith(color: text),
      ),
    );
  }
}

// ── PromptChip ────────────────────────────────────────────────────────────────
/// Chips de sugestão na tela de chat: "Show statistics", "Sales statistics"
class PromptChip extends StatelessWidget {
  const PromptChip({
    super.key,
    required this.label,
    this.isActive = false,
    this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.lime
              : (isDark ? AppColors.bgTertiaryDark : AppColors.bgTertiaryLight),
          borderRadius: BorderRadius.circular(AppRadius.full),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isActive) ...[
              const Icon(Icons.bolt, size: 14, color: Color(0xFF0A1200)),
              const SizedBox(width: 4),
            ],
            Text(
              label,
              style: AppTypography.labelMedium.copyWith(
                color: isActive
                    ? const Color(0xFF0A1200)
                    : (isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── RoundIconButton ───────────────────────────────────────────────────────────
/// Botão circular com ícone: notificação, configurações, ações inline
class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.size = 44,
    this.background,
    this.iconColor,
    this.hasBadge = false,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final double size;
  final Color? background;
  final Color? iconColor;
  final bool hasBadge;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = background ??
        (isDark ? AppColors.bgTertiaryDark : AppColors.bgTertiaryLight);
    final ic = iconColor ??
        (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight);

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: bg,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: size * 0.45, color: ic),
          ),
          if (hasBadge)
            Positioned(
              top: 2,
              right: 2,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.lime,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ── DataRowItem ───────────────────────────────────────────────────────────────
/// Item de lista no assistente: "Total Market 23,487 | -2.6%"
class DataRowItem extends StatelessWidget {
  const DataRowItem({
    super.key,
    required this.title,
    required this.value,
    required this.badge,
    this.positive = true,
    this.trailing,
    this.onTap,
  });

  final String title;
  final String value;
  final String badge;
  final bool positive;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: isDark ? AppColors.bgSecondaryDark : AppColors.bgSecondaryLight,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTypography.bodyMedium.copyWith(
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        value,
                        style: AppTypography.headingSmall.copyWith(
                          color: isDark
                              ? AppColors.textPrimaryDark
                              : AppColors.textPrimaryLight,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      StatBadge(label: badge, positive: positive),
                    ],
                  ),
                ],
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}

// ── ChatInputBar ──────────────────────────────────────────────────────────────
/// Barra de input de chat com botão de mic e send
class ChatInputBar extends StatelessWidget {
  const ChatInputBar({
    super.key,
    this.controller,
    this.hintText = 'Prompt...',
    this.onSend,
    this.onMic,
  });

  final TextEditingController? controller;
  final String hintText;
  final VoidCallback? onSend;
  final VoidCallback? onMic;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.bgTertiaryDark : AppColors.bgTertiaryLight,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        children: [
          // Mic button
          GestureDetector(
            onTap: onMic,
            child: Icon(
              Icons.mic_none_rounded,
              size: 22,
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          // TextField
          Expanded(
            child: TextField(
              controller: controller,
              style: AppTypography.bodyLarge.copyWith(
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: AppTypography.bodyLarge.copyWith(
                  color: isDark
                      ? AppColors.textTertiaryDark
                      : AppColors.textTertiaryLight,
                ),
                border:         InputBorder.none,
                isDense:        true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          // Send button
          GestureDetector(
            onTap: onSend,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.lime,
                shape: BoxShape.circle,
                boxShadow: AppShadows.limeGlow,
              ),
              child: const Icon(
                Icons.arrow_upward_rounded,
                size: 18,
                color: Color(0xFF0A1200),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── SectionHeader ─────────────────────────────────────────────────────────────
/// Header de seção com título e badge/ação opcional
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.badgeCount,
    this.action,
  });

  final String title;
  final int? badgeCount;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      children: [
        Text(
          title,
          style: AppTypography.headingSmall.copyWith(
            color: isDark
                ? AppColors.textSecondaryDark
                : AppColors.textSecondaryLight,
          ),
        ),
        const Spacer(),
        if (badgeCount != null)
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: AppColors.lime,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              '$badgeCount',
              style: AppTypography.labelMedium.copyWith(
                color: AppColors.positiveText,
              ),
            ),
          ),
        if (action != null) action!,
      ],
    );
  }
}

// ── BarChart (simples) ────────────────────────────────────────────────────────
/// Gráfico de barras com barra ativa em lime e inativas em escuro
class SimpleBarChart extends StatelessWidget {
  const SimpleBarChart({
    super.key,
    required this.bars,
    required this.labels,
    this.activeIndex = 1,
    this.height = 120,
    this.activeTooltip,
  });

  final List<double> bars;       // valores normalizados 0..1
  final List<String> labels;
  final int activeIndex;
  final double height;
  final String? activeTooltip;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      height: height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(bars.length, (i) {
          final isActive = i == activeIndex;
          final barH     = bars[i] * (height - 24); // 24 = label height
          final color    = isActive
              ? AppColors.chartBarActive
              : (isDark
                  ? AppColors.chartBarInactive
                  : AppColors.bgTertiaryLight);

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (isActive && activeTooltip != null)
                    Container(
                      margin: const EdgeInsets.only(bottom: 6),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppColors.textPrimaryDark
                            : AppColors.textPrimaryLight,
                        borderRadius: BorderRadius.circular(AppRadius.xs),
                      ),
                      child: Text(
                        activeTooltip!,
                        style: AppTypography.labelSmall.copyWith(
                          color: isDark
                              ? AppColors.textPrimaryLight
                              : AppColors.textPrimaryDark,
                        ),
                      ),
                    ),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeOutCubic,
                    height: barH,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    labels[i],
                    style: AppTypography.labelSmall.copyWith(
                      color: isDark
                          ? AppColors.textTertiaryDark
                          : AppColors.textTertiaryLight,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

// ── ConnectorButton ───────────────────────────────────────────────────────────
/// Botão de conector de dados com ícone
class ConnectorButton extends StatelessWidget {
  const ConnectorButton({
    super.key,
    required this.icon,
    this.iconColor,
    this.onTap,
    this.size = 52,
  });

  final Widget icon;
  final Color? iconColor;
  final VoidCallback? onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: isDark ? AppColors.bgTertiaryDark : AppColors.bgTertiaryLight,
          shape: BoxShape.circle,
        ),
        child: Center(child: icon),
      ),
    );
  }
}

// ── LimeButton ────────────────────────────────────────────────────────────────
/// Botão principal lime pill com ícone opcional
class LimeButton extends StatelessWidget {
  const LimeButton({
    super.key,
    required this.label,
    this.icon,
    this.onTap,
    this.fullWidth = false,
  });

  final String label;
  final IconData? icon;
  final VoidCallback? onTap;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: fullWidth ? double.infinity : null,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xl,
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: AppColors.lime,
          borderRadius: BorderRadius.circular(AppRadius.full),
          boxShadow: AppShadows.limeGlow,
        ),
        child: Row(
          mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 18, color: const Color(0xFF0A1200)),
              const SizedBox(width: AppSpacing.sm),
            ],
            Text(
              label,
              style: AppTypography.labelMedium.copyWith(
                color: const Color(0xFF0A1200),
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
