import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_result_user_source_info.dart';
import 'custom_container_user_source_info.dart';
import 'jar_uploaded_user_source_info.dart';
import 'job_execution_template.dart';
import 'managed_component_reference.dart';
import 'manual_job_trigger_config.dart';
import 'net_core_zip_uploaded_user_source_info.dart';
import 'source_uploaded_user_source_info.dart';
import 'uploaded_user_source_info.dart';
import 'war_uploaded_user_source_info.dart';

/// Job resource properties payload
class const JobResourceProperties({
  /// Referenced managed components collection
  final pulumi.Input<List<ManagedComponentReference>?>?
  managedComponentReferences,

  /// Uploaded source information of the Job.
  final pulumi.Input<dynamic>? source,

  /// The template which is applied for all executions of the Job.
  final pulumi.Input<JobExecutionTemplate?>? template,

  /// The Job trigger related configuration.
  final pulumi.Input<ManualJobTriggerConfig?>? triggerConfig,
}) {
  /// Typed view of [source].
  pulumi.Output<JobResourcePropertiesSourceUnion?>? get sourceValue =>
      switch (source) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<JobResourcePropertiesSourceUnion?>(
            input,
            (value) => value == null
                ? null
                : JobResourcePropertiesSourceUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedComponentReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedComponentReference>,
            List<Map<String, dynamic>>
          >(
            managedComponentReferences,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedComponentReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'source': ?source,
      'template':
          ?pulumi.Input.mapOptionalInputValue<
            JobExecutionTemplate,
            Map<String, dynamic>
          >(template, (value) => value.toMap()),
      'triggerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ManualJobTriggerConfig,
            Map<String, dynamic>
          >(triggerConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedComponentReferences: pulumi.decodeOptionalInput(
        map['managedComponentReferences'],
        (value) =>
            pulumi.decodeObjectList(value, ManagedComponentReference.fromMap),
      ),
      source: pulumi.decodeOptionalInput(map['source'], (value) => value),
      template: pulumi.decodeOptionalObjectInput(
        map['template'],
        JobExecutionTemplate.fromMap,
      ),
      triggerConfig: pulumi.decodeOptionalObjectInput(
        map['triggerConfig'],
        ManualJobTriggerConfig.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class JobResourcePropertiesSourceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    JobResourcePropertiesSourceUnion item => item,
    BuildResultUserSourceInfo item =>
      JobResourcePropertiesSourceUnionAsBuildResultUserSourceInfo(item),
    CustomContainerUserSourceInfo item =>
      JobResourcePropertiesSourceUnionAsCustomContainerUserSourceInfo(item),
    JarUploadedUserSourceInfo item =>
      JobResourcePropertiesSourceUnionAsJarUploadedUserSourceInfo(item),
    NetCoreZipUploadedUserSourceInfo item =>
      JobResourcePropertiesSourceUnionAsNetCoreZipUploadedUserSourceInfo(item),
    SourceUploadedUserSourceInfo item =>
      JobResourcePropertiesSourceUnionAsSourceUploadedUserSourceInfo(item),
    UploadedUserSourceInfo item =>
      JobResourcePropertiesSourceUnionAsUploadedUserSourceInfo(item),
    WarUploadedUserSourceInfo item =>
      JobResourcePropertiesSourceUnionAsWarUploadedUserSourceInfo(item),
    Map map => pulumi.decodeObject(
      map,
      JobResourcePropertiesSourceUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid JobResourcePropertiesSourceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'BuildResult' =>
      JobResourcePropertiesSourceUnionAsBuildResultUserSourceInfo(
        BuildResultUserSourceInfo.fromMap(map),
      ),
    'Container' =>
      JobResourcePropertiesSourceUnionAsCustomContainerUserSourceInfo(
        CustomContainerUserSourceInfo.fromMap(map),
      ),
    'Jar' => JobResourcePropertiesSourceUnionAsJarUploadedUserSourceInfo(
      JarUploadedUserSourceInfo.fromMap(map),
    ),
    'NetCoreZip' =>
      JobResourcePropertiesSourceUnionAsNetCoreZipUploadedUserSourceInfo(
        NetCoreZipUploadedUserSourceInfo.fromMap(map),
      ),
    'Source' => JobResourcePropertiesSourceUnionAsSourceUploadedUserSourceInfo(
      SourceUploadedUserSourceInfo.fromMap(map),
    ),
    'UploadedUserSourceInfo' =>
      JobResourcePropertiesSourceUnionAsUploadedUserSourceInfo(
        UploadedUserSourceInfo.fromMap(map),
      ),
    'War' => JobResourcePropertiesSourceUnionAsWarUploadedUserSourceInfo(
      WarUploadedUserSourceInfo.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown JobResourcePropertiesSourceUnion discriminator',
    ),
  };
}

final class const JobResourcePropertiesSourceUnionAsBuildResultUserSourceInfo(
  final BuildResultUserSourceInfo value,
) extends JobResourcePropertiesSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'BuildResult', ...value.toMap()};
}

final class const JobResourcePropertiesSourceUnionAsCustomContainerUserSourceInfo(
  final CustomContainerUserSourceInfo value,
) extends JobResourcePropertiesSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Container', ...value.toMap()};
}

final class const JobResourcePropertiesSourceUnionAsJarUploadedUserSourceInfo(
  final JarUploadedUserSourceInfo value,
) extends JobResourcePropertiesSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Jar', ...value.toMap()};
}

final class const JobResourcePropertiesSourceUnionAsNetCoreZipUploadedUserSourceInfo(
  final NetCoreZipUploadedUserSourceInfo value,
) extends JobResourcePropertiesSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'NetCoreZip', ...value.toMap()};
}

final class const JobResourcePropertiesSourceUnionAsSourceUploadedUserSourceInfo(
  final SourceUploadedUserSourceInfo value,
) extends JobResourcePropertiesSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Source', ...value.toMap()};
}

final class const JobResourcePropertiesSourceUnionAsUploadedUserSourceInfo(
  final UploadedUserSourceInfo value,
) extends JobResourcePropertiesSourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'UploadedUserSourceInfo',
    ...value.toMap(),
  };
}

final class const JobResourcePropertiesSourceUnionAsWarUploadedUserSourceInfo(
  final WarUploadedUserSourceInfo value,
) extends JobResourcePropertiesSourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'War', ...value.toMap()};
}
