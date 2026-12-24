import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the API request model used to call the storage service. When not specified, the default value of RequestModel REQUEST_MODEL_VIRTUAL_HOSTED_STYLE is used.
enum S3CompatibleMetadataRequestModel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  requestModelUnspecified("REQUEST_MODEL_UNSPECIFIED"),
  requestModelVirtualHostedStyle("REQUEST_MODEL_VIRTUAL_HOSTED_STYLE"),
  requestModelPathStyle("REQUEST_MODEL_PATH_STYLE");

  static S3CompatibleMetadataRequestModel fromValue(String value) =>
      switch (value) {
        "REQUEST_MODEL_UNSPECIFIED" => .requestModelUnspecified,
        "REQUEST_MODEL_VIRTUAL_HOSTED_STYLE" => .requestModelVirtualHostedStyle,
        "REQUEST_MODEL_PATH_STYLE" => .requestModelPathStyle,
        _ => throw ArgumentError(
          'Unknown S3CompatibleMetadataRequestModel value: $value',
        ),
      };
}
