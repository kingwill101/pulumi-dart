// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'front_end_configuration.dart';
import 'storage_type.dart';

class const ArcConfiguration({
  final pulumi.Input<String?>? artifactStorageAccessMode,
  final pulumi.Input<String?>? artifactStorageClassName,
  final pulumi.Input<String?>? artifactStorageMountPath,
  final pulumi.Input<String?>? artifactStorageNodeName,
  final pulumi.Input<StorageType?>? artifactsStorageType,
  final pulumi.Input<FrontEndConfiguration?>? frontEndServiceConfiguration,
  final pulumi.Input<String?>? kubeConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactStorageAccessMode': ?artifactStorageAccessMode,
      'artifactStorageClassName': ?artifactStorageClassName,
      'artifactStorageMountPath': ?artifactStorageMountPath,
      'artifactStorageNodeName': ?artifactStorageNodeName,
      'artifactsStorageType':
          ?pulumi.Input.mapOptionalInputValue<StorageType, String>(
            artifactsStorageType,
            (value) => value.wireValue,
          ),
      'frontEndServiceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FrontEndConfiguration,
            Map<String, dynamic>
          >(frontEndServiceConfiguration, (value) => value.toMap()),
      'kubeConfig': ?kubeConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactStorageAccessMode: pulumi.decodeOptionalInput(
        map['artifactStorageAccessMode'],
        pulumi.decodeString,
      ),
      artifactStorageClassName: pulumi.decodeOptionalInput(
        map['artifactStorageClassName'],
        pulumi.decodeString,
      ),
      artifactStorageMountPath: pulumi.decodeOptionalInput(
        map['artifactStorageMountPath'],
        pulumi.decodeString,
      ),
      artifactStorageNodeName: pulumi.decodeOptionalInput(
        map['artifactStorageNodeName'],
        pulumi.decodeString,
      ),
      artifactsStorageType: pulumi.decodeEnumOptionalInput(
        map['artifactsStorageType'],
        StorageType.fromValue,
      ),
      frontEndServiceConfiguration: pulumi.decodeOptionalObjectInput(
        map['frontEndServiceConfiguration'],
        FrontEndConfiguration.fromMap,
      ),
      kubeConfig: pulumi.decodeOptionalInput(
        map['kubeConfig'],
        pulumi.decodeString,
      ),
    );
  }
}
