// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_droplet_autoscale_config.dart';
import 'get_droplet_autoscale_current_utilization.dart';
import 'get_droplet_autoscale_droplet_template.dart';

/// Result data returned by getDropletAutoscale.
class const GetDropletAutoscaleResult({
  final List<GetDropletAutoscaleConfig>? configs,
  final String? createdAt,
  final List<GetDropletAutoscaleCurrentUtilization>? currentUtilizations,
  final List<GetDropletAutoscaleDropletTemplate>? dropletTemplates,
  final String? id,
  final String? name,
  final String? status,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configs': ?switch (configs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDropletAutoscaleConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createdAt': ?createdAt,
      'currentUtilizations': ?switch (currentUtilizations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDropletAutoscaleCurrentUtilization,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dropletTemplates': ?switch (dropletTemplates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDropletAutoscaleDropletTemplate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'status': ?status,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configs: pulumi.decodeOptional(
        map['configs'],
        (value) =>
            pulumi.decodeObjectList(value, GetDropletAutoscaleConfig.fromMap),
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      currentUtilizations: pulumi.decodeOptional(
        map['currentUtilizations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDropletAutoscaleCurrentUtilization.fromMap,
        ),
      ),
      dropletTemplates: pulumi.decodeOptional(
        map['dropletTemplates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDropletAutoscaleDropletTemplate.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
