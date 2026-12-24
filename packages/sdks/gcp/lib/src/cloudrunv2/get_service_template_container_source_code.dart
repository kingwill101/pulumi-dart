// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_template_container_source_code_cloud_storage_source.dart';

class const GetServiceTemplateContainerSourceCode({
  /// Cloud Storage source.
  required final pulumi.Input<
    List<GetServiceTemplateContainerSourceCodeCloudStorageSource>
  >
  cloudStorageSources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudStorageSources':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateContainerSourceCodeCloudStorageSource>,
            List<Map<String, dynamic>>
          >(
            cloudStorageSources,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateContainerSourceCodeCloudStorageSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudStorageSources: pulumi.decodeInput(
        map['cloudStorageSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateContainerSourceCodeCloudStorageSource.fromMap,
        ),
      ),
    );
  }
}
