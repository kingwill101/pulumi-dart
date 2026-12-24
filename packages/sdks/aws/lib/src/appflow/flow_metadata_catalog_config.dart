// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_metadata_catalog_config_glue_data_catalog.dart';

class const FlowMetadataCatalogConfig({
  /// Configuration that determines how Amazon AppFlow catalogs data with the AWS Glue Data Catalog. See the `metadata_catalog_config.glue_data_catalog` Block for details.
  final pulumi.Input<FlowMetadataCatalogConfigGlueDataCatalog?>?
  glueDataCatalog,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'glueDataCatalog':
          ?pulumi.Input.mapOptionalInputValue<
            FlowMetadataCatalogConfigGlueDataCatalog,
            Map<String, dynamic>
          >(glueDataCatalog, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      glueDataCatalog: pulumi.decodeOptionalObjectInput(
        map['glueDataCatalog'],
        FlowMetadataCatalogConfigGlueDataCatalog.fromMap,
      ),
    );
  }
}
