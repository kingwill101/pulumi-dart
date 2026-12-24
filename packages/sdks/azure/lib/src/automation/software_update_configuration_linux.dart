// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SoftwareUpdateConfigurationLinux({
  /// Specifies the list of update classifications included in the Software Update Configuration. Possible values are `Unclassified`, `Critical`, `Security` and `Other`.
  required final pulumi.Input<List<String>> classificationsIncludeds,

  /// Specifies a list of packages to excluded from the Software Update Configuration.
  final pulumi.Input<List<String>?>? excludedPackages,

  /// Specifies a list of packages to included from the Software Update Configuration.
  final pulumi.Input<List<String>?>? includedPackages,

  /// Specifies the reboot settings after software update, possible values are `IfRequired`, `Never`, `RebootOnly` and `Always`. Defaults to `IfRequired`.
  final pulumi.Input<String?>? reboot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classificationsIncludeds': classificationsIncludeds,
      'excludedPackages': ?excludedPackages,
      'includedPackages': ?includedPackages,
      'reboot': ?reboot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classificationsIncludeds: pulumi.decodeInput(
        map['classificationsIncludeds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludedPackages: pulumi.decodeOptionalInput(
        map['excludedPackages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedPackages: pulumi.decodeOptionalInput(
        map['includedPackages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      reboot: pulumi.decodeOptionalInput(map['reboot'], pulumi.decodeString),
    );
  }
}
