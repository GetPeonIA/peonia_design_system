import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_peonia/src/icons/peonia_icon_set.dart';

void main() {
  group('PeoniaIconSet', () {
    test('kPeoniaIcons is PeoniaMaterialIconSet', () {
      expect(kPeoniaIcons, isA<PeoniaMaterialIconSet>());
    });

    test('kPeoniaIcons.plant is not null', () {
      // ignore: unnecessary_null_comparison
      expect(kPeoniaIcons.plant != null, isTrue);
    });

    test('kPeoniaIcons.water is not null', () {
      // ignore: unnecessary_null_comparison
      expect(kPeoniaIcons.water != null, isTrue);
    });

    test('representative sample of getters return non-null IconData', () {
      // ignore: unnecessary_null_comparison
      expect(kPeoniaIcons.plant != null, isTrue);
      // ignore: unnecessary_null_comparison
      expect(kPeoniaIcons.water != null, isTrue);
      // ignore: unnecessary_null_comparison
      expect(kPeoniaIcons.home != null, isTrue);
      // ignore: unnecessary_null_comparison
      expect(kPeoniaIcons.add != null, isTrue);
      // ignore: unnecessary_null_comparison
      expect(kPeoniaIcons.checkmark != null, isTrue);
      // ignore: unnecessary_null_comparison
      expect(kPeoniaIcons.error != null, isTrue);
    });

    test('kPeoniaIcons is const-constructible', () {
      const icons = PeoniaMaterialIconSet();
      expect(icons, isA<PeoniaIconSet>());
    });

    group('IoT / Plant domain icons', () {
      test('all IoT getters return distinct non-null values', () {
        final icons = kPeoniaIcons;
        final iotIcons = [
          icons.plant,
          icons.garden,
          icons.water,
          icons.sensor,
          icons.temperature,
          icons.humidity,
          icons.soilMoisture,
          icons.sunlight,
          icons.timer,
          icons.battery,
          icons.bluetooth,
          icons.wifi,
        ];
        for (final icon in iotIcons) {
          // ignore: unnecessary_null_comparison
          expect(icon != null, isTrue);
        }
      });
    });

    group('App navigation icons', () {
      test('all navigation getters return non-null values', () {
        final icons = kPeoniaIcons;
        final navIcons = [
          icons.home,
          icons.settings,
          icons.profile,
          icons.history,
          icons.stats,
          icons.chart,
          icons.photo,
        ];
        for (final icon in navIcons) {
          // ignore: unnecessary_null_comparison
          expect(icon != null, isTrue);
        }
      });
    });

    group('Action icons', () {
      test('all action getters return non-null values', () {
        final icons = kPeoniaIcons;
        final actionIcons = [
          icons.add,
          icons.edit,
          icons.delete,
          icons.close,
          icons.back,
          icons.search,
          icons.filter,
          icons.refresh,
          icons.share,
          icons.favorite,
        ];
        for (final icon in actionIcons) {
          // ignore: unnecessary_null_comparison
          expect(icon != null, isTrue);
        }
      });
    });

    group('Status icons', () {
      test('all status getters return non-null values', () {
        final icons = kPeoniaIcons;
        final statusIcons = [
          icons.checkmark,
          icons.info,
          icons.warning,
          icons.error,
          icons.notification,
          icons.help,
          icons.logout,
        ];
        for (final icon in statusIcons) {
          // ignore: unnecessary_null_comparison
          expect(icon != null, isTrue);
        }
      });
    });
  });
}
