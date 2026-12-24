// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'istio_certificate_authority.dart';
import 'istio_components.dart';

/// Istio service mesh configuration.
class const IstioServiceMesh({
  /// Istio Service Mesh Certificate Authority (CA) configuration. For now, we only support plugin certificates as described here https://aka.ms/asm-plugin-ca
  final pulumi.Input<IstioCertificateAuthority?>? certificateAuthority,

  /// Istio components configuration.
  final pulumi.Input<IstioComponents?>? components,

  /// The list of revisions of the Istio control plane. When an upgrade is not in progress, this holds one value. When canary upgrade is in progress, this can only hold two consecutive values. For more information, see: https://learn.microsoft.com/en-us/azure/aks/istio-upgrade
  final pulumi.Input<List<String>?>? revisions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthority':
          ?pulumi.Input.mapOptionalInputValue<
            IstioCertificateAuthority,
            Map<String, dynamic>
          >(certificateAuthority, (value) => value.toMap()),
      'components':
          ?pulumi.Input.mapOptionalInputValue<
            IstioComponents,
            Map<String, dynamic>
          >(components, (value) => value.toMap()),
      'revisions': ?revisions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthority: pulumi.decodeOptionalObjectInput(
        map['certificateAuthority'],
        IstioCertificateAuthority.fromMap,
      ),
      components: pulumi.decodeOptionalObjectInput(
        map['components'],
        IstioComponents.fromMap,
      ),
      revisions: pulumi.decodeOptionalInput(
        map['revisions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
