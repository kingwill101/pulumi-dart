// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_container.dart';
import 'job_template_init_container.dart';
import 'job_template_volume.dart';

class const JobTemplate({
  /// A `container` block as defined below.
  required final pulumi.Input<List<JobTemplateContainer>> containers,

  /// A `initContainer` block as defined below.
  final pulumi.Input<List<JobTemplateInitContainer>?>? initContainers,

  /// A `volume` block as defined below.
  final pulumi.Input<List<JobTemplateVolume>?>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containers':
          pulumi.Input.mapInputValue<
            List<JobTemplateContainer>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  JobTemplateContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'initContainers':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobTemplateInitContainer>,
            List<Map<String, dynamic>>
          >(
            initContainers,
            (value) =>
                pulumi.Input.encodeList<
                  JobTemplateInitContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobTemplateVolume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  JobTemplateVolume,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containers: pulumi.decodeInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(value, JobTemplateContainer.fromMap),
      ),
      initContainers: pulumi.decodeOptionalInput(
        map['initContainers'],
        (value) =>
            pulumi.decodeObjectList(value, JobTemplateInitContainer.fromMap),
      ),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, JobTemplateVolume.fromMap),
      ),
    );
  }
}
