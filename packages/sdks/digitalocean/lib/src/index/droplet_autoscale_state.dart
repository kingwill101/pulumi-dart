// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'droplet_autoscale_config.dart';
import 'droplet_autoscale_current_utilization.dart';
import 'droplet_autoscale_droplet_template.dart';

/// Input properties used for looking up and filtering DropletAutoscale resources.
class const DropletAutoscaleState({
  /// The configuration parameters for Droplet Autoscale pool, the supported arguments are
  /// documented below.
  final pulumi.Input<DropletAutoscaleConfig?>? config,

  /// Created at timestamp for the Droplet Autoscale pool.
  final pulumi.Input<String?>? createdAt,

  /// The current average resource utilization of the Droplet Autoscale pool, this attribute further
  /// embeds `memory` and `cpu` attributes to respectively report utilization data.
  final pulumi.Input<List<DropletAutoscaleCurrentUtilization>?>?
  currentUtilizations,

  /// The droplet template parameters for Droplet Autoscale pool, the supported arguments
  /// are documented below.
  final pulumi.Input<DropletAutoscaleDropletTemplate?>? dropletTemplate,

  /// The name of the Droplet Autoscale pool.
  final pulumi.Input<String?>? name,

  /// Droplet Autoscale pool health status; this reflects if the pool is currently healthy and ready to accept
  /// traffic, or in an error state and needs user intervention.
  final pulumi.Input<String?>? status,

  /// Updated at timestamp for the Droplet Autoscale pool.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            DropletAutoscaleConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'createdAt': ?createdAt,
      'currentUtilizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<DropletAutoscaleCurrentUtilization>,
            List<Map<String, dynamic>>
          >(
            currentUtilizations,
            (value) =>
                pulumi.Input.encodeList<
                  DropletAutoscaleCurrentUtilization,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dropletTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            DropletAutoscaleDropletTemplate,
            Map<String, dynamic>
          >(dropletTemplate, (value) => value.toMap()),
      'name': ?name,
      'status': ?status,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        DropletAutoscaleConfig.fromMap,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      currentUtilizations: pulumi.decodeOptionalInput(
        map['currentUtilizations'],
        (value) => pulumi.decodeObjectList(
          value,
          DropletAutoscaleCurrentUtilization.fromMap,
        ),
      ),
      dropletTemplate: pulumi.decodeOptionalObjectInput(
        map['dropletTemplate'],
        DropletAutoscaleDropletTemplate.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
