import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_fabric_specific_details_response.dart';
import 'encryption_details_response.dart';
import 'health_error_response.dart';
import 'hyper_vsite_details_response.dart';
import 'in_mage_rcm_fabric_specific_details_response.dart';
import 'vmm_details_response.dart';
import 'vmware_details_response.dart';
import 'vmware_v2_fabric_specific_details_response.dart';

/// Fabric properties.
class const FabricPropertiesResponse({
  /// BCDR state of the fabric.
  final pulumi.Input<String?>? bcdrState,

  /// Fabric specific settings.
  final pulumi.Input<dynamic>? customDetails,

  /// Encryption details for the fabric.
  final pulumi.Input<EncryptionDetailsResponse?>? encryptionDetails,

  /// Friendly name of the fabric.
  final pulumi.Input<String?>? friendlyName,

  /// Health of fabric.
  final pulumi.Input<String?>? health,

  /// Fabric health error details.
  final pulumi.Input<List<HealthErrorResponse>?>? healthErrorDetails,

  /// Dra Registration Id.
  final pulumi.Input<String?>? internalIdentifier,

  /// Rollover encryption details for the fabric.
  final pulumi.Input<EncryptionDetailsResponse?>? rolloverEncryptionDetails,
}) {
  /// Typed view of [customDetails].
  pulumi.Output<FabricPropertiesResponseCustomDetailsUnion?>?
  get customDetailsValue => switch (customDetails) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<FabricPropertiesResponseCustomDetailsUnion?>(
        input,
        (value) => value == null
            ? null
            : FabricPropertiesResponseCustomDetailsUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bcdrState': ?bcdrState,
      'customDetails': ?customDetails,
      'encryptionDetails':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionDetailsResponse,
            Map<String, dynamic>
          >(encryptionDetails, (value) => value.toMap()),
      'friendlyName': ?friendlyName,
      'health': ?health,
      'healthErrorDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<HealthErrorResponse>,
            List<Map<String, dynamic>>
          >(
            healthErrorDetails,
            (value) =>
                pulumi.Input.encodeList<
                  HealthErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'internalIdentifier': ?internalIdentifier,
      'rolloverEncryptionDetails':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionDetailsResponse,
            Map<String, dynamic>
          >(rolloverEncryptionDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bcdrState: pulumi.decodeOptionalInput(
        map['bcdrState'],
        pulumi.decodeString,
      ),
      customDetails: pulumi.decodeOptionalInput(
        map['customDetails'],
        (value) => value,
      ),
      encryptionDetails: pulumi.decodeOptionalObjectInput(
        map['encryptionDetails'],
        EncryptionDetailsResponse.fromMap,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      health: pulumi.decodeOptionalInput(map['health'], pulumi.decodeString),
      healthErrorDetails: pulumi.decodeOptionalInput(
        map['healthErrorDetails'],
        (value) => pulumi.decodeObjectList(value, HealthErrorResponse.fromMap),
      ),
      internalIdentifier: pulumi.decodeOptionalInput(
        map['internalIdentifier'],
        pulumi.decodeString,
      ),
      rolloverEncryptionDetails: pulumi.decodeOptionalObjectInput(
        map['rolloverEncryptionDetails'],
        EncryptionDetailsResponse.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class FabricPropertiesResponseCustomDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FabricPropertiesResponseCustomDetailsUnion item => item,
    AzureFabricSpecificDetailsResponse item =>
      FabricPropertiesResponseCustomDetailsUnionAsAzureFabricSpecificDetailsResponse(
        item,
      ),
    HyperVSiteDetailsResponse item =>
      FabricPropertiesResponseCustomDetailsUnionAsHyperVSiteDetailsResponse(
        item,
      ),
    InMageRcmFabricSpecificDetailsResponse item =>
      FabricPropertiesResponseCustomDetailsUnionAsInMageRcmFabricSpecificDetailsResponse(
        item,
      ),
    VmmDetailsResponse item =>
      FabricPropertiesResponseCustomDetailsUnionAsVmmDetailsResponse(item),
    VMwareDetailsResponse item =>
      FabricPropertiesResponseCustomDetailsUnionAsVMwareDetailsResponse(item),
    VMwareV2FabricSpecificDetailsResponse item =>
      FabricPropertiesResponseCustomDetailsUnionAsVMwareV2FabricSpecificDetailsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      FabricPropertiesResponseCustomDetailsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FabricPropertiesResponseCustomDetailsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'Azure' =>
      FabricPropertiesResponseCustomDetailsUnionAsAzureFabricSpecificDetailsResponse(
        AzureFabricSpecificDetailsResponse.fromMap(map),
      ),
    'HyperVSite' =>
      FabricPropertiesResponseCustomDetailsUnionAsHyperVSiteDetailsResponse(
        HyperVSiteDetailsResponse.fromMap(map),
      ),
    'InMageRcm' =>
      FabricPropertiesResponseCustomDetailsUnionAsInMageRcmFabricSpecificDetailsResponse(
        InMageRcmFabricSpecificDetailsResponse.fromMap(map),
      ),
    'VMM' => FabricPropertiesResponseCustomDetailsUnionAsVmmDetailsResponse(
      VmmDetailsResponse.fromMap(map),
    ),
    'VMware' =>
      FabricPropertiesResponseCustomDetailsUnionAsVMwareDetailsResponse(
        VMwareDetailsResponse.fromMap(map),
      ),
    'VMwareV2' =>
      FabricPropertiesResponseCustomDetailsUnionAsVMwareV2FabricSpecificDetailsResponse(
        VMwareV2FabricSpecificDetailsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown FabricPropertiesResponseCustomDetailsUnion discriminator',
    ),
  };
}

final class const FabricPropertiesResponseCustomDetailsUnionAsAzureFabricSpecificDetailsResponse(
  final AzureFabricSpecificDetailsResponse value,
) extends FabricPropertiesResponseCustomDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'instanceType': 'Azure', ...value.toMap()};
}

final class const FabricPropertiesResponseCustomDetailsUnionAsHyperVSiteDetailsResponse(
  final HyperVSiteDetailsResponse value,
) extends FabricPropertiesResponseCustomDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'HyperVSite',
    ...value.toMap(),
  };
}

final class const FabricPropertiesResponseCustomDetailsUnionAsInMageRcmFabricSpecificDetailsResponse(
  final InMageRcmFabricSpecificDetailsResponse value,
) extends FabricPropertiesResponseCustomDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'InMageRcm',
    ...value.toMap(),
  };
}

final class const FabricPropertiesResponseCustomDetailsUnionAsVmmDetailsResponse(
  final VmmDetailsResponse value,
) extends FabricPropertiesResponseCustomDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'instanceType': 'VMM', ...value.toMap()};
}

final class const FabricPropertiesResponseCustomDetailsUnionAsVMwareDetailsResponse(
  final VMwareDetailsResponse value,
) extends FabricPropertiesResponseCustomDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'instanceType': 'VMware', ...value.toMap()};
}

final class const FabricPropertiesResponseCustomDetailsUnionAsVMwareV2FabricSpecificDetailsResponse(
  final VMwareV2FabricSpecificDetailsResponse value,
) extends FabricPropertiesResponseCustomDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'VMwareV2',
    ...value.toMap(),
  };
}
