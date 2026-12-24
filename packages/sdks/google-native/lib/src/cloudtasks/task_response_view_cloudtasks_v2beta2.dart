import 'package:pulumi/pulumi.dart' as pulumi;

/// The response_view specifies which subset of the Task will be returned. By default response_view is BASIC; not all information is retrieved by default because some data, such as payloads, might be desirable to return only when needed because of its large size or because of the sensitivity of data that it contains. Authorization for FULL requires `cloudtasks.tasks.fullView` [Google IAM](https://cloud.google.com/iam/) permission on the Task resource.
enum TaskResponseViewCloudtasksV2beta2(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  viewUnspecified("VIEW_UNSPECIFIED"),
  basic("BASIC"),
  full("FULL");

  static TaskResponseViewCloudtasksV2beta2 fromValue(String value) =>
      switch (value) {
        "VIEW_UNSPECIFIED" => .viewUnspecified,
        "BASIC" => .basic,
        "FULL" => .full,
        _ => throw ArgumentError(
          'Unknown TaskResponseViewCloudtasksV2beta2 value: $value',
        ),
      };
}
