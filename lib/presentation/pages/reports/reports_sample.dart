// Reports sample - fictitious preview shown instead of the reports to free users

import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/currency_provider.dart' as currency_pkg;
import '../../../core/l10n/language_provider.dart';
import '../../../core/l10n/strings.dart';
import '../../../core/settings/locale_helper.dart';
import '../../widgets/premium_gate.dart';
import 'reports_page.dart';

/// Made-up figures; the user's rides and expenses are never read here.
/// Amounts are a month in BRL, scaled to the user's currency so the sample
/// looks plausible anywhere.
class ReportsSampleData {
  const ReportsSampleData._();

  static const earningsBrl = 3456.78;
  static const commissionsBrl = 691.36;
  static const otherExpensesBrl = 812.40;
  static const rides = 87;
  static const distanceKm = 1234.5;
  static const hours = 98.0;

  static const _unitsPerBrl = {
    'BRL': 1.0,
    'EUR': 0.17,
    'USD': 0.18,
    'MXN': 3.4,
    'COP': 700.0,
    'CLP': 170.0,
    'ARS': 250.0,
    'IDR': 3000.0,
    'INR': 16.0,
  };

  static double unitsPerBrl(String currencyCode) =>
      _unitsPerBrl[currencyCode] ?? 1.0;
}

class ReportsLockedPreview extends ConsumerWidget {
  const ReportsLockedPreview({super.key = const Key('reports-locked')});

  static const _blur = 7.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(appLanguageProvider);
    final theme = Theme.of(context);

    return Stack(
      children: [
        Positioned.fill(
          child: ClipRect(
            child: IgnorePointer(
              child: ExcludeSemantics(
                child: ImageFiltered(
                  imageFilter: ImageFilter.blur(
                    sigmaX: _blur,
                    sigmaY: _blur,
                    tileMode: TileMode.decal,
                  ),
                  child: const SingleChildScrollView(
                    key: Key('reports-sample'),
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.all(16),
                    child: _SampleBody(),
                  ),
                ),
              ),
            ),
          ),
        ),
        Align(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Card(
                elevation: 6,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        key: const Key('reports-sample-banner'),
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.lock_outline,
                              color: theme.colorScheme.primary),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              lang.tr('premium.reports.sampleBanner'),
                              style: theme.textTheme.bodyLarge,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      FilledButton(
                        key: const Key('reports-upgrade'),
                        onPressed: () => ensurePremium(context, ref),
                        child: Text(lang.tr('premium.cta')),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SampleBody extends ConsumerWidget {
  const _SampleBody();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(appLanguageProvider);
    final currency = ref.watch(currency_pkg.appCurrencyProvider);
    final titleStyle = Theme.of(context).textTheme.titleLarge;

    final rate = ReportsSampleData.unitsPerBrl(currency.code);
    String money(double brl) =>
        LocalizedCurrency.formatFor(brl * rate, currency);
    const earnings = ReportsSampleData.earningsBrl;
    const totalExpenses =
        ReportsSampleData.commissionsBrl + ReportsSampleData.otherExpensesBrl;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(lang.tr('reports.summary'), style: titleStyle),
                const SizedBox(height: 16),
                ReportSummaryRow(
                  label: lang.tr('reports.totalEarnings'),
                  value: money(earnings),
                  isPositive: true,
                ),
                ReportSummaryRow(
                  label: lang.tr('reports.commissions'),
                  value: money(ReportsSampleData.commissionsBrl),
                  isPositive: false,
                  isLightValue: true,
                ),
                ReportSummaryRow(
                  label: lang.tr('reports.otherExpenses'),
                  value: money(ReportsSampleData.otherExpensesBrl),
                  isPositive: false,
                  isLightValue: true,
                ),
                ReportSummaryRow(
                  label: lang.tr('reports.totalExpenses'),
                  value: money(totalExpenses),
                  isPositive: false,
                ),
                const Divider(),
                ReportSummaryRow(
                  label: lang.tr('reports.netProfit'),
                  value: money(earnings - totalExpenses),
                  isPositive: true,
                  isTotal: true,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(lang.tr('reports.metrics'), style: titleStyle),
                const SizedBox(height: 16),
                ReportMetricRow(
                  label: lang.tr('reports.ridesDone'),
                  value: '${ReportsSampleData.rides}',
                ),
                ReportMetricRow(
                  label: lang.tr('reports.totalKm'),
                  value: '${ReportsSampleData.distanceKm} km',
                ),
                ReportMetricRow(
                  label: lang.tr('reports.hoursWorked'),
                  value: '${ReportsSampleData.hours.toStringAsFixed(1)}h',
                ),
                ReportMetricRow(
                  label: lang.tr('reports.avgPerKm'),
                  value: '${money(earnings / ReportsSampleData.distanceKm)}/km',
                ),
                ReportMetricRow(
                  label: lang.tr('reports.avgPerHour'),
                  value: '${money(earnings / ReportsSampleData.hours)}/h',
                ),
                ReportMetricRow(
                  label: lang.tr('reports.avgPerRide'),
                  value: money(earnings / ReportsSampleData.rides),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
