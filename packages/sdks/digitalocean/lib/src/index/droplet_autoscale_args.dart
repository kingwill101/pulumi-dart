// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'droplet_autoscale_config.dart';
import 'droplet_autoscale_droplet_template.dart';

/// {@template pulumi_index_droplet_autoscale_droplet_autoscale_args_doc}
/// The set of arguments for DropletAutoscale.
/// {@endtemplate}
/// {@macro pulumi_index_droplet_autoscale_droplet_autoscale_args_doc}
class const DropletAutoscaleArgs({
  /// The configuration parameters for Droplet Autoscale pool, the supported arguments are
  /// documented below.
  required final pulumi.Input<DropletAutoscaleConfig> config,

  /// The droplet template parameters for Droplet Autoscale pool, the supported arguments
  /// are documented below.
  required final pulumi.Input<DropletAutoscaleDropletTemplate> dropletTemplate,

  /// The name of the Droplet Autoscale pool.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            DropletAutoscaleConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'dropletTemplate':
          pulumi.Input.mapInputValue<
            DropletAutoscaleDropletTemplate,
            Map<String, dynamic>
          >(dropletTemplate, (value) => value.toMap()),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        DropletAutoscaleConfig.fromMap,
      ),
      dropletTemplate: pulumi.decodeObjectInput(
        map['dropletTemplate'],
        DropletAutoscaleDropletTemplate.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
