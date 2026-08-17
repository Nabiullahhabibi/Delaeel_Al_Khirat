import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../utils/localization/app_localizations.dart';
import '../../viewmodel/tasbeeh_viewmodel.dart';
import '../widgets/responsive_padding.dart';

class TasbeehScreen extends StatefulWidget {
  const TasbeehScreen({super.key});

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  @override
  void deactivate() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<TasbeehViewModel>().pauseIfRunning();
    });
    super.deactivate();
  }

  @override
  Widget build(BuildContext context) {
    final int count = context.select<TasbeehViewModel, int>((p) => p.count);
    final double progress = context.select<TasbeehViewModel, double>(
      (p) => p.progress,
    );
    final bool isPaused = context.select<TasbeehViewModel, bool>(
      (p) => p.isPaused,
    );
    final t = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(t.t('tasbeeh_counter')),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: ResponsivePadding(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _WatchCard(
              count: count,
              elapsedValue: const _ElapsedText(),
              labelCount: t.t('count'),
              labelElapsed: t.t('elapsed'),
              progress: progress,
            ),
            const SizedBox(height: 28),
            Row(
              children: [
                _ActionChipButton(
                  icon: Icons.restart_alt,
                  label: t.t('reset_count'),
                  onTap: () => context.read<TasbeehViewModel>().resetCount(),
                ),
                const SizedBox(width: 12),
                _ActionChipButton(
                  icon: isPaused ? Icons.play_arrow : Icons.pause,
                  label: isPaused ? t.t('resume') : t.t('pause'),
                  onTap: () => context.read<TasbeehViewModel>().togglePause(),
                ),
                const SizedBox(width: 12),
                _ActionChipButton(
                  icon: Icons.timer_off,
                  label: t.t('reset_time'),
                  onTap: () => context.read<TasbeehViewModel>().resetTime(),
                ),
              ],
            ),
            const Spacer(),
            Center(
              child: _PrimaryCountButton(
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.read<TasbeehViewModel>().increment();
                },
                label: t.t('tasbeeh_button'),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _WatchCard extends StatelessWidget {
  final int count;
  final Widget elapsedValue;
  final String labelCount;
  final String labelElapsed;
  final double progress;

  const _WatchCard({
    required this.count,
    required this.elapsedValue,
    required this.labelCount,
    required this.labelElapsed,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: colors.shadow.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: 170,
            height: 170,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 110,
                  height: 110,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 10,
                    backgroundColor: colors.surfaceVariant,
                  ),
                ),
                Text(
                  count.toString(),
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
              decoration: BoxDecoration(
                color: colors.surfaceVariant,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: colors.shadow.withOpacity(0.05),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    labelElapsed,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  elapsedValue,
                  const SizedBox(height: 8),
                  Text(
                    labelCount,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ElapsedText extends StatefulWidget {
  const _ElapsedText();

  @override
  State<_ElapsedText> createState() => _ElapsedTextState();
}

class _ElapsedTextState extends State<_ElapsedText> {
  Timer? _timer;
  bool? _running;
  String _elapsedText = '00:00';

  @override
  void initState() {
    super.initState();
    _elapsedText = _formatDuration(context.read<TasbeehViewModel>().elapsed);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool running = context.select<TasbeehViewModel, bool>(
      (p) => p.startTime != null && !p.isPaused,
    );
    if (_running != running) {
      _running = running;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _syncTimer(running);
      });
    }

    return Text(
      _elapsedText,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: 1.5,
      ),
    );
  }

  void _syncTimer(bool running) {
    if (running) {
      _timer ??= Timer.periodic(const Duration(seconds: 1), (_) {
        _updateElapsed();
      });
    } else {
      _timer?.cancel();
      _timer = null;
      _updateElapsed();
    }
  }

  void _updateElapsed() {
    if (!mounted) return;
    final Duration elapsed = context.read<TasbeehViewModel>().elapsed;
    setState(() {
      _elapsedText = _formatDuration(elapsed);
    });
  }
}

String _formatDuration(Duration duration) {
  final int minutes = duration.inMinutes.remainder(60);
  final int seconds = duration.inSeconds.remainder(60);
  return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
}

class _PrimaryCountButton extends StatelessWidget {
  final VoidCallback onTap;
  final String label;

  const _PrimaryCountButton({required this.onTap, required this.label});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(90),
          child: Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [colors.primary, colors.primaryContainer],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: colors.primary.withOpacity(0.35),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Center(
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.onPrimary.withOpacity(0.1),
                  border: Border.all(
                    color: colors.onPrimary.withOpacity(0.2),
                    width: 2,
                  ),
                ),
                child: Icon(
                  Icons.fingerprint,
                  size: 48,
                  color: colors.onPrimary,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}

class _ActionChipButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionChipButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: colors.outlineVariant),
          ),
          child: Column(
            children: [
              Icon(icon, size: 20),
              const SizedBox(height: 6),
              Text(
                label,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Here’s the previous full `tasbeeh_screen.dart` (the version with the global 1‑second timer that causes the idle frame churn). You can drop this in to reproduce the performance issue and take your screenshots.

// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:provider/provider.dart';
// import '../../providers/tasbeeh_provider.dart';
// import '../../utils/localization/app_localizations.dart';
// import '../widgets/responsive_padding.dart';

// class TasbeehScreen extends StatefulWidget {
//   const TasbeehScreen({super.key});

//   @override
//   State<TasbeehScreen> createState() => _TasbeehScreenState();
// }

// class _TasbeehScreenState extends State<TasbeehScreen> {
//   Timer? _ticker;

//   @override
//   void initState() {
//     super.initState();
//     _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
//       if (mounted) setState(() {});
//     });
//   }

//   @override
//   void dispose() {
//     _ticker?.cancel();
//     super.dispose();
//   }

//   @override
//   void deactivate() {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (!mounted) return;
//       context.read<TasbeehProvider>().pauseIfRunning();
//     });
//     super.deactivate();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final tasbeeh = context.watch<TasbeehProvider>();
//     final colors = Theme.of(context).colorScheme;
//     final Duration elapsed = tasbeeh.elapsed;
//     final t = AppLocalizations.of(context);

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(t.t('tasbeeh_counter')),
//         centerTitle: true,
//         automaticallyImplyLeading: false,
//       ),
//       body: ResponsivePadding(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             _WatchCard(
//               count: tasbeeh.count,
//               elapsed: _formatDuration(elapsed),
//               labelCount: t.t('count'),
//               labelElapsed: t.t('elapsed'),
//               progress: tasbeeh.progress,
//             ),
//             const SizedBox(height: 28),
//             Row(
//               children: [
//                 _ActionChipButton(
//                   icon: Icons.restart_alt,
//                   label: t.t('reset_count'),
//                   onTap: tasbeeh.resetCount,
//                 ),
//                 const SizedBox(width: 12),
//                 _ActionChipButton(
//                   icon: tasbeeh.isPaused ? Icons.play_arrow : Icons.pause,
//                   label: tasbeeh.isPaused ? t.t('resume') : t.t('pause'),
//                   onTap: tasbeeh.togglePause,
//                 ),
//                 const SizedBox(width: 12),
//                 _ActionChipButton(
//                   icon: Icons.timer_off,
//                   label: t.t('reset_time'),
//                   onTap: tasbeeh.resetTime,
//                 ),
//               ],
//             ),
//             const Spacer(),
//             Center(
//               child: _PrimaryCountButton(
//                 onTap: () {
//                   HapticFeedback.lightImpact();
//                   tasbeeh.increment();
//                 },
//                 label: t.t('tasbeeh_button'),
//               ),
//             ),
//             const SizedBox(height: 8),
//           ],
//         ),
//       ),
//     );
//   }

//   String _formatDuration(Duration duration) {
//     final int minutes = duration.inMinutes.remainder(60);
//     final int seconds = duration.inSeconds.remainder(60);
//     return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
//   }
// }

// class _WatchCard extends StatelessWidget {
//   final int count;
//   final String elapsed;
//   final String labelCount;
//   final String labelElapsed;
//   final double progress;

//   const _WatchCard({
//     required this.count,
//     required this.elapsed,
//     required this.labelCount,
//     required this.labelElapsed,
//     required this.progress,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final colors = Theme.of(context).colorScheme;
//     return Container(
//       padding: const EdgeInsets.all(22),
//       decoration: BoxDecoration(
//         color: colors.surface,
//         borderRadius: BorderRadius.circular(24),
//         border: Border.all(color: colors.outlineVariant),
//         boxShadow: [
//           BoxShadow(
//             color: colors.shadow.withOpacity(0.08),
//             blurRadius: 16,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           SizedBox(
//             width: 170,
//             height: 170,
//             child: Stack(
//               alignment: Alignment.center,
//               children: [
//                 SizedBox(
//                   width: 110,
//                   height: 110,
//                   child: CircularProgressIndicator(
//                     value: progress,
//                     strokeWidth: 10,
//                     backgroundColor: colors.surfaceVariant,
//                   ),
//                 ),
//                 Text(
//                   count.toString(),
//                   style: Theme.of(context).textTheme.displayMedium?.copyWith(
//                     fontWeight: FontWeight.w800,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(width: 18),
//           Expanded(
//             child: Container(
//               padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
//               decoration: BoxDecoration(
//                 color: colors.surfaceVariant,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                     color: colors.shadow.withOpacity(0.05),
//                     blurRadius: 12,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     labelElapsed,
//                     style: Theme.of(context).textTheme.bodySmall,
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     elapsed,
//                     style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                       fontWeight: FontWeight.w700,
//                       letterSpacing: 1.5,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     labelCount,
//                     style: Theme.of(context).textTheme.bodySmall,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _PrimaryCountButton extends StatelessWidget {
//   final VoidCallback onTap;
//   final String label;

//   const _PrimaryCountButton({required this.onTap, required this.label});

//   @override
//   Widget build(BuildContext context) {
//     final colors = Theme.of(context).colorScheme;
//     return Column(
//       children: [
//         InkWell(
//           onTap: onTap,
//           borderRadius: BorderRadius.circular(90),
//           child: Container(
//             width: 160,
//             height: 160,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: LinearGradient(
//                 colors: [colors.primary, colors.primaryContainer],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: colors.primary.withOpacity(0.35),
//                   blurRadius: 24,
//                   offset: const Offset(0, 10),
//                 ),
//               ],
//             ),
//             child: Center(
//               child: Container(
//                 width: 120,
//                 height: 120,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: colors.onPrimary.withOpacity(0.1),
//                   border: Border.all(
//                     color: colors.onPrimary.withOpacity(0.2),
//                     width: 2,
//                   ),
//                 ),
//                 child: Icon(
//                   Icons.fingerprint,
//                   size: 48,
//                   color: colors.onPrimary,
//                 ),
//               ),
//             ),
//           ),
//         ),
//         const SizedBox(height: 12),
//         Text(
//           label,
//           style: Theme.of(
//             context,
//           ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
//         ),
//       ],
//     );
//   }
// }

// class _ActionChipButton extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final VoidCallback onTap;

//   const _ActionChipButton({
//     required this.icon,
//     required this.label,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final colors = Theme.of(context).colorScheme;
//     return Expanded(
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(14),
//         child: Container(
//           padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
//           decoration: BoxDecoration(
//             color: colors.surface,
//             borderRadius: BorderRadius.circular(14),
//             border: Border.all(color: colors.outlineVariant),
//           ),
//           child: Column(
//             children: [
//               Icon(icon, size: 20),
//               const SizedBox(height: 6),
//               Text(
//                 label,
//                 textAlign: TextAlign.center,
//                 style: Theme.of(context).textTheme.bodySmall,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
