// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_mediation_transformation.dart';

class const PipelineMediation({
  /// Transformation defines the way to transform an incoming message.
  /// Structure is documented below.
  final pulumi.Input<PipelineMediationTransformation?>? transformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'transformation':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineMediationTransformation,
            Map<String, dynamic>
          >(transformation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      transformation: pulumi.decodeOptionalObjectInput(
        map['transformation'],
        PipelineMediationTransformation.fromMap,
      ),
    );
  }
}
