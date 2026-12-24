// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_template_container_source_code_cloud_storage_source.dart';

class const ServiceTemplateContainerSourceCode({
  /// Cloud Storage source.
  /// Structure is documented below.
  final pulumi.Input<ServiceTemplateContainerSourceCodeCloudStorageSource?>?
  cloudStorageSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudStorageSource':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTemplateContainerSourceCodeCloudStorageSource,
            Map<String, dynamic>
          >(cloudStorageSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudStorageSource: pulumi.decodeOptionalObjectInput(
        map['cloudStorageSource'],
        ServiceTemplateContainerSourceCodeCloudStorageSource.fromMap,
      ),
    );
  }
}
