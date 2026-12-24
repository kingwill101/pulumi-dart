// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'derived_containeranalysis_v1beta1.dart';

/// Details of an image occurrence.
class const GrafeasV1beta1ImageDetails({
  /// Immutable. The child image derived from the base image.
  required final pulumi.Input<DerivedContaineranalysisV1beta1> derivedImage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'derivedImage':
          pulumi.Input.mapInputValue<
            DerivedContaineranalysisV1beta1,
            Map<String, dynamic>
          >(derivedImage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      derivedImage: pulumi.decodeObjectInput(
        map['derivedImage'],
        DerivedContaineranalysisV1beta1.fromMap,
      ),
    );
  }
}
