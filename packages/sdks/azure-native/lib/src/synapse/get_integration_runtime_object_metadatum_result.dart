import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssis_environment_response.dart';
import 'ssis_folder_response.dart';
import 'ssis_package_response.dart';
import 'ssis_project_response.dart';

/// Result data returned by getIntegrationRuntimeObjectMetadatum.
class const GetIntegrationRuntimeObjectMetadatumResult({
  /// The link to the next page of results, if any remaining results exist.
  final String? nextLink,

  /// List of SSIS object metadata.
  final List<dynamic>? value,
}) {
  /// Typed view of [value].
  List<GetIntegrationRuntimeObjectMetadatumResultValueUnion>? get valueValue =>
      pulumi.decodeOptional<
        List<GetIntegrationRuntimeObjectMetadatumResultValueUnion>
      >(
        value,
        (items) => pulumi
            .decodeList<GetIntegrationRuntimeObjectMetadatumResultValueUnion>(
              items,
              GetIntegrationRuntimeObjectMetadatumResultValueUnion.fromValue,
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nextLink': ?nextLink, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetIntegrationRuntimeObjectMetadatumResultValueUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetIntegrationRuntimeObjectMetadatumResultValueUnion item => item,
    SsisEnvironmentResponse item =>
      GetIntegrationRuntimeObjectMetadatumResultValueUnionAsSsisEnvironmentResponse(
        item,
      ),
    SsisFolderResponse item =>
      GetIntegrationRuntimeObjectMetadatumResultValueUnionAsSsisFolderResponse(
        item,
      ),
    SsisPackageResponse item =>
      GetIntegrationRuntimeObjectMetadatumResultValueUnionAsSsisPackageResponse(
        item,
      ),
    SsisProjectResponse item =>
      GetIntegrationRuntimeObjectMetadatumResultValueUnionAsSsisProjectResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetIntegrationRuntimeObjectMetadatumResultValueUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetIntegrationRuntimeObjectMetadatumResultValueUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Environment' =>
      GetIntegrationRuntimeObjectMetadatumResultValueUnionAsSsisEnvironmentResponse(
        SsisEnvironmentResponse.fromMap(map),
      ),
    'Folder' =>
      GetIntegrationRuntimeObjectMetadatumResultValueUnionAsSsisFolderResponse(
        SsisFolderResponse.fromMap(map),
      ),
    'Package' =>
      GetIntegrationRuntimeObjectMetadatumResultValueUnionAsSsisPackageResponse(
        SsisPackageResponse.fromMap(map),
      ),
    'Project' =>
      GetIntegrationRuntimeObjectMetadatumResultValueUnionAsSsisProjectResponse(
        SsisProjectResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetIntegrationRuntimeObjectMetadatumResultValueUnion discriminator',
    ),
  };
}

final class const GetIntegrationRuntimeObjectMetadatumResultValueUnionAsSsisEnvironmentResponse(
  final SsisEnvironmentResponse value,
) extends GetIntegrationRuntimeObjectMetadatumResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Environment', ...value.toMap()};
}

final class const GetIntegrationRuntimeObjectMetadatumResultValueUnionAsSsisFolderResponse(
  final SsisFolderResponse value,
) extends GetIntegrationRuntimeObjectMetadatumResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Folder', ...value.toMap()};
}

final class const GetIntegrationRuntimeObjectMetadatumResultValueUnionAsSsisPackageResponse(
  final SsisPackageResponse value,
) extends GetIntegrationRuntimeObjectMetadatumResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Package', ...value.toMap()};
}

final class const GetIntegrationRuntimeObjectMetadatumResultValueUnionAsSsisProjectResponse(
  final SsisProjectResponse value,
) extends GetIntegrationRuntimeObjectMetadatumResultValueUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Project', ...value.toMap()};
}
