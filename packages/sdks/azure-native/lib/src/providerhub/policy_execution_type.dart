import 'package:pulumi/pulumi.dart' as pulumi;

/// The policy execution type.
enum PolicyExecutionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  executePolicies("ExecutePolicies"),
  bypassPolicies("BypassPolicies"),
  expectPartialPutRequests("ExpectPartialPutRequests");

  static PolicyExecutionType fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "ExecutePolicies" => .executePolicies,
    "BypassPolicies" => .bypassPolicies,
    "ExpectPartialPutRequests" => .expectPartialPutRequests,
    _ => throw ArgumentError('Unknown PolicyExecutionType value: $value'),
  };
}
