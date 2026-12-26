import 'package:pulumi_dart_build/pulumi_dart_build.dart';
import 'package:test/test.dart';

void main() {
  group('flutter build web', () {
    test('renders mode, defines, base href and wasm flags', () {
      final script = renderDartBuildScript(
        target: DartBuildTarget.flutterWeb(
          mode: FlutterBuildMode.release,
          baseHref: '/app/',
          buildName: '1.2.3',
          buildNumber: '42',
          dartDefines: {'APP_ID': 'abc'},
          webDefines: {'WEB_ONLY': 'yes'},
          wasm: true,
          stripWasm: false,
        ),
        dartExecutable: 'dart',
        flutterExecutable: '/opt/flutter/bin/flutter',
        resolvedDefines: {'APP_ID': 'abc'},
        resolvedWebDefines: {'WEB_ONLY': 'yes'},
        pubFlag: '--no-pub',
      );

      expect(
        script,
        contains(
          "'/opt/flutter/bin/flutter' build web --release "
          "--target='lib/main.dart' --output='build/web' --no-pub",
        ),
      );
      expect(script, contains("--build-name='1.2.3'"));
      expect(script, contains("--build-number='42'"));
      expect(script, contains("--dart-define='APP_ID=abc'"));
      expect(script, contains("--web-define='WEB_ONLY=yes'"));
      expect(script, contains("--base-href='/app/'"));
      expect(script, contains('--wasm'));
      expect(script, contains('--no-strip-wasm'));
      expect(script, contains("tar -czf 'build/web.tar.gz' -C 'build/web' ."));
      // pubFlag governs Flutter; no separate `pub get` line is emitted.
      expect(script, isNot(contains('pub get')));
    });

    test('validate base href and optimisation level', () {
      expect(
        () => DartBuildTarget.flutterWeb(baseHref: 'app'),
        throwsArgumentError,
      );
      expect(
        () => DartBuildTarget.flutterWeb(optimizationLevel: 9),
        throwsRangeError,
      );
    });

    test('requires a flutter executable', () {
      expect(
        () => renderDartBuildScript(
          target: DartBuildTarget.flutterWeb(),
          dartExecutable: 'dart',
        ),
        throwsStateError,
      );
    });
  });

  group('flutter build bundle', () {
    test('renders debug default with asset dir and platform', () {
      final script = renderDartBuildScript(
        target: DartBuildTarget.flutterBundle(
          targetPlatform: FlutterTargetPlatform.linuxArm64,
          trackWidgetCreation: false,
        ),
        dartExecutable: 'dart',
        flutterExecutable: 'flutter',
      );

      expect(
        script,
        contains(
          "'flutter' build bundle --debug "
          "--target='lib/main.dart' --asset-dir='build/flutter_assets'",
        ),
      );
      expect(script, contains("--target-platform='linux-arm64'"));
      expect(script, contains('--no-track-widget-creation'));
      expect(
        script,
        contains(
          "tar -czf 'build/flutter_assets.tar.gz' -C 'build/flutter_assets' .",
        ),
      );
    });
  });

  test('flutter pub flag mapping', () {
    expect(flutterPubFlag(DartPubGetMode.auto), isNull);
    expect(flutterPubFlag(DartPubGetMode.always), '--pub');
    expect(flutterPubFlag(DartPubGetMode.never), '--no-pub');
  });
}
