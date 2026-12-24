// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Mcc cache node resource install script properties.
class const CacheNodeInstallPropertiesResponse({
  /// Mcc cache node resource Id.
  final pulumi.Input<String?>? cacheNodeId,

  /// Mcc customer resource Id.
  final pulumi.Input<String?>? customerId,

  /// Mcc primary account key. Internal to Mcc.
  required final pulumi.Input<String> primaryAccountKey,

  /// Mcc Iot Central temporary device registration key, used once.
  required final pulumi.Input<String> registrationKey,

  /// Mcc secondary account key. Internal to Mcc.
  required final pulumi.Input<String> secondaryAccountKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheNodeId': ?cacheNodeId,
      'customerId': ?customerId,
      'primaryAccountKey': primaryAccountKey,
      'registrationKey': registrationKey,
      'secondaryAccountKey': secondaryAccountKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheNodeId: pulumi.decodeOptionalInput(
        map['cacheNodeId'],
        pulumi.decodeString,
      ),
      customerId: pulumi.decodeOptionalInput(
        map['customerId'],
        pulumi.decodeString,
      ),
      primaryAccountKey: pulumi.decodeInput(
        map['primaryAccountKey'],
        pulumi.decodeString,
      ),
      registrationKey: pulumi.decodeInput(
        map['registrationKey'],
        pulumi.decodeString,
      ),
      secondaryAccountKey: pulumi.decodeInput(
        map['secondaryAccountKey'],
        pulumi.decodeString,
      ),
    );
  }
}
