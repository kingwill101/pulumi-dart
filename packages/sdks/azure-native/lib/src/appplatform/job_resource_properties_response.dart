import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_result_user_source_info_response.dart';
import 'custom_container_user_source_info_response.dart';
import 'jar_uploaded_user_source_info_response.dart';
import 'job_execution_template_response.dart';
import 'managed_component_reference_response.dart';
import 'manual_job_trigger_config_response.dart';
import 'net_core_zip_uploaded_user_source_info_response.dart';
import 'source_uploaded_user_source_info_response.dart';
import 'uploaded_user_source_info_response.dart';
import 'war_uploaded_user_source_info_response.dart';

/// Job resource properties payload
class const JobResourcePropertiesResponse({
  /// Referenced managed components collection
  final pulumi.Input<List<ManagedComponentReferenceResponse>?>?
  managedComponentReferences,

  /// Provisioning state of the Job
  required final pulumi.Input<String> provisioningState,

  /// Uploaded source information of the Job.
  final pulumi.Input<dynamic>? source,

  /// The template which is applied for all executions of the Job.
  final pulumi.Input<JobExecutionTemplateResponse?>? template,

  /// The Job trigger related configuration.
  final pulumi.Input<ManualJobTriggerConfigResponse?>? triggerConfig,
}) {
  /// Typed view of [source].
  pulumi.Output<JobResourcePropertiesResponseSourceUnion?>? get sourceValue =>
      switch (source) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<JobResourcePropertiesResponseSourceUnion?>(
            input,
            (value) => value == null
                ? null
                : JobResourcePropertiesResponseSourceUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedComponentReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedComponentReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            managedComponentReferences,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedComponentReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'source': ?source,
      'template':
          ?pulumi.Input.mapOptionalInputValue<
            JobExecutionTemplateResponse,
            Map<String, dynamic>
          >(template, (value) => value.toMap()),
      'triggerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ManualJobTriggerConfigResponse,
            Map<String, dynamic>
          >(triggerConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedComponentReferences: pulumi.decodeOptionalInput(
        map['managedComponentReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedComponentReferenceResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], (value) => value),
      template: pulumi.decodeOptionalObjectInput(
        map['template'],
        JobExecutionTemplateResponse.fromMap,
      ),
      triggerConfig: pulumi.decodeOptionalObjectInput(
        map['triggerConfig'],
        ManualJobTriggerConfigResponse.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class JobResourcePropertiesResponseSourceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    JobResourcePropertiesResponseSourceUnion item => item,
    BuildResultUserSourceInfoResponse item =>
      JobResourcePropertiesResponseSourceUnionAsBuildResultUserSourceInfoResponse(
        item,
      ),
    CustomContainerUserSourceInfoResponse item =>
      JobResourcePropertiesResponseSourceUnionAsCustomContainerUserSourceInfoResponse(
        item,
      ),
    JarUploadedUserSourceInfoResponse item =>
      JobResourcePropertiesResponseSourceUnionAsJarUploadedUserSourceInfoResponse(
        item,
      ),
    NetCoreZipUploadedUserSourceInfoResponse item =>
      JobResourcePropertiesResponseSourceUnionAsNetCoreZipUploadedUserSourceInfoResponse(
        item,
      ),
    SourceUploadedUserSourceInfoResponse item =>
      JobResourcePropertiesResponseSourceUnionAsSourceUploadedUserSourceInfoResponse(
        item,
      ),
    UploadedUserSourceInfoResponse item =>
      JobResourcePropertiesResponseSourceUnionAsUploadedUserSourceInfoResponse(
        item,
      ),
    WarUploadedUserSourceInfoResponse item =>
      JobResourcePropertiesResponseSourceUnionAsWarUploadedUserSourceInfoResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      JobResourcePropertiesResponseSourceUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid JobResourcePropertiesResponseSourceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'BuildResult' =>
      JobResourcePropertiesResponseSourceUnionAsBuildResultUserSourceInfoResponse(
        BuildResultUserSourceInfoResponse.fromMap(map),
      ),
    'Container' =>
      JobResourcePropertiesResponseSourceUnionAsCustomContainerUserSourceInfoResponse(
        CustomContainerUserSourceInfoResponse.fromMap(map),
      ),
    'Jar' =>
      JobResourcePropertiesResponseSourceUnionAsJarUploadedUserSourceInfoResponse(
        JarUploadedUserSourceInfoResponse.fromMap(map),
      ),
    'NetCoreZip' =>
      JobResourcePropertiesResponseSourceUnionAsNetCoreZipUploadedUserSourceInfoResponse(
        NetCoreZipUploadedUserSourceInfoResponse.fromMap(map),
      ),
    'Source' =>
      JobResourcePropertiesResponseSourceUnionAsSourceUploadedUserSourceInfoResponse(
        SourceUploadedUserSourceInfoResponse.fromMap(map),
      ),
    'UploadedUserSourceInfo' =>
      JobResourcePropertiesResponseSourceUnionAsUploadedUserSourceInfoResponse(
        UploadedUserSourceInfoResponse.fromMap(map),
      ),
    'War' =>
      JobResourcePropertiesResponseSourceUnionAsWarUploadedUserSourceInfoResponse(
        WarUploadedUserSourceInfoResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown JobResourcePropertiesResponseSourceUnion discriminator',
    ),
  };
}

final class const JobResourcePropertiesResponseSourceUnionAsBuildResultUserSourceInfoResponse(
  final BuildResultUserSourceInfoResponse value,
) extends JobResourcePropertiesResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'BuildResult', ...value.toMap()};
}

final class const JobResourcePropertiesResponseSourceUnionAsCustomContainerUserSourceInfoResponse(
  final CustomContainerUserSourceInfoResponse value,
) extends JobResourcePropertiesResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Container', ...value.toMap()};
}

final class const JobResourcePropertiesResponseSourceUnionAsJarUploadedUserSourceInfoResponse(
  final JarUploadedUserSourceInfoResponse value,
) extends JobResourcePropertiesResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Jar', ...value.toMap()};
}

final class const JobResourcePropertiesResponseSourceUnionAsNetCoreZipUploadedUserSourceInfoResponse(
  final NetCoreZipUploadedUserSourceInfoResponse value,
) extends JobResourcePropertiesResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'NetCoreZip', ...value.toMap()};
}

final class const JobResourcePropertiesResponseSourceUnionAsSourceUploadedUserSourceInfoResponse(
  final SourceUploadedUserSourceInfoResponse value,
) extends JobResourcePropertiesResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Source', ...value.toMap()};
}

final class const JobResourcePropertiesResponseSourceUnionAsUploadedUserSourceInfoResponse(
  final UploadedUserSourceInfoResponse value,
) extends JobResourcePropertiesResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'UploadedUserSourceInfo',
    ...value.toMap(),
  };
}

final class const JobResourcePropertiesResponseSourceUnionAsWarUploadedUserSourceInfoResponse(
  final WarUploadedUserSourceInfoResponse value,
) extends JobResourcePropertiesResponseSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'War', ...value.toMap()};
}
