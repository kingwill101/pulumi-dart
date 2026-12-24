// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_mapping_spec_certificate_mode.dart';

/// The desired state of the Domain Mapping.
class const DomainMappingSpec({
  /// The mode of the certificate.
  final pulumi.Input<DomainMappingSpecCertificateMode?>? certificateMode,

  /// If set, the mapping will override any mapping set before this spec was set. It is recommended that the user leaves this empty to receive an error warning about a potential conflict and only set it once the respective UI has given such a warning.
  final pulumi.Input<bool?>? forceOverride,

  /// The name of the Knative Route that this DomainMapping applies to. The route must exist.
  final pulumi.Input<String?>? routeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateMode':
          ?pulumi.Input.mapOptionalInputValue<
            DomainMappingSpecCertificateMode,
            String
          >(certificateMode, (value) => value.wireValue),
      'forceOverride': ?forceOverride,
      'routeName': ?routeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateMode: pulumi.decodeEnumOptionalInput(
        map['certificateMode'],
        DomainMappingSpecCertificateMode.fromValue,
      ),
      forceOverride: pulumi.decodeOptionalInput(
        map['forceOverride'],
        pulumi.decodeBool,
      ),
      routeName: pulumi.decodeOptionalInput(
        map['routeName'],
        pulumi.decodeString,
      ),
    );
  }
}
