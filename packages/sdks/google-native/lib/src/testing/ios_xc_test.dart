// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_reference.dart';

/// A test of an iOS application that uses the XCTest framework. Xcode supports the option to "build for testing", which generates an .xctestrun file that contains a test specification (arguments, test methods, etc). This test type accepts a zip file containing the .xctestrun file and the corresponding contents of the Build/Products directory that contains all the binaries needed to run the tests.
class const IosXcTest({
  /// The option to test special app entitlements. Setting this would re-sign the app having special entitlements with an explicit application-identifier. Currently supports testing aps-environment entitlement.
  final pulumi.Input<bool?>? testSpecialEntitlements,

  /// The .zip containing the .xctestrun file and the contents of the DerivedData/Build/Products directory. The .xctestrun file in this zip is ignored if the xctestrun field is specified.
  required final pulumi.Input<FileReference> testsZip,

  /// The Xcode version that should be used for the test. Use the TestEnvironmentDiscoveryService to get supported options. Defaults to the latest Xcode version Firebase Test Lab supports.
  final pulumi.Input<String?>? xcodeVersion,

  /// An .xctestrun file that will override the .xctestrun file in the tests zip. Because the .xctestrun file contains environment variables along with test methods to run and/or ignore, this can be useful for sharding tests. Default is taken from the tests zip.
  final pulumi.Input<FileReference?>? xctestrun,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'testSpecialEntitlements': ?testSpecialEntitlements,
      'testsZip':
          pulumi.Input.mapInputValue<FileReference, Map<String, dynamic>>(
            testsZip,
            (value) => value.toMap(),
          ),
      'xcodeVersion': ?xcodeVersion,
      'xctestrun':
          ?pulumi.Input.mapOptionalInputValue<
            FileReference,
            Map<String, dynamic>
          >(xctestrun, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      testSpecialEntitlements: pulumi.decodeOptionalInput(
        map['testSpecialEntitlements'],
        pulumi.decodeBool,
      ),
      testsZip: pulumi.decodeObjectInput(
        map['testsZip'],
        FileReference.fromMap,
      ),
      xcodeVersion: pulumi.decodeOptionalInput(
        map['xcodeVersion'],
        pulumi.decodeString,
      ),
      xctestrun: pulumi.decodeOptionalObjectInput(
        map['xctestrun'],
        FileReference.fromMap,
      ),
    );
  }
}
