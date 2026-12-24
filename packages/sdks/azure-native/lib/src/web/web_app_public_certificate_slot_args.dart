// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_certificate_location.dart';

/// {@template pulumi_web_web_app_public_certificate_slot_args_doc}
/// The set of arguments for WebAppPublicCertificateSlot.
/// {@endtemplate}
/// {@macro pulumi_web_web_app_public_certificate_slot_args_doc}
class const WebAppPublicCertificateSlotArgs({
  /// Public Certificate byte array
  final pulumi.Input<String?>? blob,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Name of the app.
  required final pulumi.Input<String> name,

  /// Public Certificate Location
  final pulumi.Input<PublicCertificateLocation?>? publicCertificateLocation,

  /// Public certificate name.
  final pulumi.Input<String?>? publicCertificateName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the deployment slot. If a slot is not specified, the API the named binding for the production slot.
  required final pulumi.Input<String> slot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blob': ?blob,
      'kind': ?kind,
      'name': name,
      'publicCertificateLocation':
          ?pulumi.Input.mapOptionalInputValue<
            PublicCertificateLocation,
            String
          >(publicCertificateLocation, (value) => value.wireValue),
      'publicCertificateName': ?publicCertificateName,
      'resourceGroupName': resourceGroupName,
      'slot': slot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blob: pulumi.decodeOptionalInput(map['blob'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      publicCertificateLocation: pulumi.decodeEnumOptionalInput(
        map['publicCertificateLocation'],
        PublicCertificateLocation.fromValue,
      ),
      publicCertificateName: pulumi.decodeOptionalInput(
        map['publicCertificateName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
    );
  }
}
