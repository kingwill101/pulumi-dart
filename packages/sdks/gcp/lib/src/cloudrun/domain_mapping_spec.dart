// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainMappingSpec({
  /// The mode of the certificate.
  /// Default value is `AUTOMATIC`.
  /// Possible values are: `NONE`, `AUTOMATIC`.
  final pulumi.Input<String?>? certificateMode,

  /// If set, the mapping will override any mapping set before this spec was set.
  /// It is recommended that the user leaves this empty to receive an error
  /// warning about a potential conflict and only set it once the respective UI
  /// has given such a warning.
  final pulumi.Input<bool?>? forceOverride,

  /// The name of the Cloud Run Service that this DomainMapping applies to.
  /// The route must exist.
  required final pulumi.Input<String> routeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateMode': ?certificateMode,
      'forceOverride': ?forceOverride,
      'routeName': routeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateMode: pulumi.decodeOptionalInput(
        map['certificateMode'],
        pulumi.decodeString,
      ),
      forceOverride: pulumi.decodeOptionalInput(
        map['forceOverride'],
        pulumi.decodeBool,
      ),
      routeName: pulumi.decodeInput(map['routeName'], pulumi.decodeString),
    );
  }
}
