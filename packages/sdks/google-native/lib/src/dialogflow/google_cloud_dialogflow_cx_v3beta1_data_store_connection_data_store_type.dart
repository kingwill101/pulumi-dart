import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the connected data store.
enum GoogleCloudDialogflowCxV3beta1DataStoreConnectionDataStoreType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  dataStoreTypeUnspecified("DATA_STORE_TYPE_UNSPECIFIED"),
  publicWeb("PUBLIC_WEB"),
  unstructured("UNSTRUCTURED"),
  structured("STRUCTURED");

  static GoogleCloudDialogflowCxV3beta1DataStoreConnectionDataStoreType
  fromValue(String value) => switch (value) {
    "DATA_STORE_TYPE_UNSPECIFIED" => .dataStoreTypeUnspecified,
    "PUBLIC_WEB" => .publicWeb,
    "UNSTRUCTURED" => .unstructured,
    "STRUCTURED" => .structured,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowCxV3beta1DataStoreConnectionDataStoreType value: $value',
    ),
  };
}
