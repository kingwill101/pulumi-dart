import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Indicates whether the filter matches rows with values that are present in the list or those with values not present in it.
enum ValueListFilterValuePresentList(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePresentInListUnspecified("VALUE_PRESENT_IN_LIST_UNSPECIFIED"),
  valuePresentInListIfValueList("VALUE_PRESENT_IN_LIST_IF_VALUE_LIST"),
  valuePresentInListIfValueNotList("VALUE_PRESENT_IN_LIST_IF_VALUE_NOT_LIST");

  static ValueListFilterValuePresentList fromValue(String value) =>
      switch (value) {
        "VALUE_PRESENT_IN_LIST_UNSPECIFIED" => .valuePresentInListUnspecified,
        "VALUE_PRESENT_IN_LIST_IF_VALUE_LIST" => .valuePresentInListIfValueList,
        "VALUE_PRESENT_IN_LIST_IF_VALUE_NOT_LIST" =>
          .valuePresentInListIfValueNotList,
        _ => throw ArgumentError(
          'Unknown ValueListFilterValuePresentList value: $value',
        ),
      };
}
