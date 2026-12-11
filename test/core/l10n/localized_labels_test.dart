import 'package:carjobfinance/core/constants/app_constants.dart';
import 'package:carjobfinance/core/l10n/currencies.dart';
import 'package:carjobfinance/core/l10n/ride_type_labels.dart';
import 'package:carjobfinance/core/l10n/strings.dart';
import 'package:flutter_test/flutter_test.dart';

String Function(String) _trFor(String tag) => (key) => Strings.t(key, tag);

const _spanishTags = ['es_MX', 'es_CO', 'es_CL', 'es_AR', 'es_ES'];

void main() {
  group('localizedRideType', () {
    test('translates the stored Portuguese value for display', () {
      expect(localizedRideType('Comum', _trFor('en_US')), 'Standard');
      expect(localizedRideType('Compartilhada', _trFor('es_MX')), 'Compartido');
      expect(localizedRideType('Entrega', _trFor('hi_IN')), 'डिलीवरी');
    });

    test('keeps the stored value in pt_BR', () {
      for (final type in AppConstants.rideTypes) {
        expect(localizedRideType(type, _trFor('pt_BR')), type);
      }
    });

    test('shows an unknown stored value unchanged', () {
      expect(localizedRideType('Outro', _trFor('en_US')), 'Outro');
    });

    test('every non-Portuguese language translates the main ride types', () {
      const tags = [
        'en_US',
        'es_MX',
        'es_CO',
        'es_CL',
        'es_AR',
        'es_ES',
        'id_ID',
        'hi_IN',
      ];
      const types = ['Comum', 'Conforto', 'Compartilhada'];
      for (final tag in tags) {
        for (final type in types) {
          expect(localizedRideType(type, _trFor(tag)), isNot(type),
              reason: '$tag/$type');
        }
      }
    });
  });

  group('AppCurrency.nameIn', () {
    test('uses the name of the language on screen', () {
      final usd = currencyForCode('USD')!;
      expect(usd.nameIn(_trFor('en_US')), 'US dollar');
      expect(usd.nameIn(_trFor('es_MX')), 'Dólar estadounidense');
      expect(usd.nameIn(_trFor('pt_BR')), 'Dólar americano');
      expect(currencyForCode('INR')!.nameIn(_trFor('hi_IN')), 'भारतीय रुपया');
    });

    test('translates the currencies whose names differ from Portuguese', () {
      const tags = [
        'en_US',
        'es_MX',
        'es_CO',
        'es_CL',
        'es_AR',
        'es_ES',
        'id_ID',
        'hi_IN',
      ];
      for (final tag in tags) {
        for (final code in ['BRL', 'USD', 'INR']) {
          final currency = currencyForCode(code)!;
          expect(
            currency.nameIn(_trFor(tag)),
            isNot(currency.nameIn(_trFor('pt_BR'))),
            reason: '$tag/$code',
          );
        }
      }
    });
  });

  group('Spanish bundles', () {
    test('use "viaje" instead of the English "ride"', () {
      const keys = [
        'nav.rides',
        'dash.newRide',
        'dash.recentRides',
        'rides.title',
        'rides.new',
        'rides.empty',
        'rides.sectionType',
        'reports.ridesDone',
        'settings.clearDataSub',
      ];
      for (final tag in _spanishTags) {
        for (final key in keys) {
          expect(Strings.t(key, tag),
              isNot(matches(RegExp(r'\bride', caseSensitive: false))),
              reason: '$tag/$key');
        }
        expect(Strings.t('rides.title', tag), 'Viajes', reason: tag);
      }
    });

    test('dashboard km label fits the metric pill', () {
      expect(Strings.t('dash.kmDriven', 'es_MX'), 'Km totales');
    });
  });
}
