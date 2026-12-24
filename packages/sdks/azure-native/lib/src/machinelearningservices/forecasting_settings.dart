import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_forecast_horizon.dart';
import 'auto_seasonality.dart';
import 'auto_target_lags.dart';
import 'auto_target_rolling_window_size.dart';
import 'custom_forecast_horizon.dart';
import 'custom_seasonality.dart';
import 'custom_target_lags.dart';
import 'custom_target_rolling_window_size.dart';

/// Forecasting specific parameters.
class ForecastingSettings {
  /// Country or region for holidays for forecasting tasks.
  /// These should be ISO 3166 two-letter country/region codes, for example 'US' or 'GB'.
  final pulumi.Input<String?>? countryOrRegionForHolidays;

  /// Number of periods between the origin time of one CV fold and the next fold. For
  /// example, if `CVStepSize` = 3 for daily data, the origin time for each fold will be
  /// three days apart.
  final pulumi.Input<int?>? cvStepSize;

  /// Flag for generating lags for the numeric features.
  final pulumi.Input<dynamic>? featureLags;

  /// The desired maximum forecast horizon in units of time-series frequency.
  final pulumi.Input<dynamic>? forecastHorizon;

  /// When forecasting, this parameter represents the period with which the forecast is desired, for example daily, weekly, yearly, etc. The forecast frequency is dataset frequency by default.
  final pulumi.Input<String?>? frequency;

  /// Set time series seasonality as an integer multiple of the series frequency.
  /// If seasonality is set to 'auto', it will be inferred.
  final pulumi.Input<dynamic>? seasonality;

  /// The parameter defining how if AutoML should handle short time series.
  final pulumi.Input<dynamic>? shortSeriesHandlingConfig;

  /// Target aggregate function.
  final pulumi.Input<dynamic>? targetAggregateFunction;

  /// The number of past periods to lag from the target column.
  final pulumi.Input<dynamic>? targetLags;

  /// The number of past periods used to create a rolling window average of the target column.
  final pulumi.Input<dynamic>? targetRollingWindowSize;

  /// The name of the time column. This parameter is required when forecasting to specify the datetime column in the input data used for building the time series and inferring its frequency.
  final pulumi.Input<String?>? timeColumnName;

  /// The names of columns used to group a timeseries. It can be used to create multiple series.
  /// If grain is not defined, the data set is assumed to be one time-series. This parameter is used with task type forecasting.
  final pulumi.Input<List<String>?>? timeSeriesIdColumnNames;

  /// Configure STL Decomposition of the time-series target column.
  final pulumi.Input<dynamic>? useStl;

  /// Creates a new [ForecastingSettings].
  /// [countryOrRegionForHolidays] Country or region for holidays for forecasting tasks.
  /// [cvStepSize] Number of periods between the origin time of one CV fold and the next fold. For
  /// [featureLags] Flag for generating lags for the numeric features.
  /// [forecastHorizon] The desired maximum forecast horizon in units of time-series frequency.
  /// [frequency] When forecasting, this parameter represents the period with which the forecast is desired, for example daily, weekly, yearly, etc. The forecast frequency is dataset frequency by default.
  /// [seasonality] Set time series seasonality as an integer multiple of the series frequency.
  /// [shortSeriesHandlingConfig] The parameter defining how if AutoML should handle short time series.
  /// [targetAggregateFunction] Target aggregate function.
  /// [targetLags] The number of past periods to lag from the target column.
  /// [targetRollingWindowSize] The number of past periods used to create a rolling window average of the target column.
  /// [timeColumnName] The name of the time column. This parameter is required when forecasting to specify the datetime column in the input data used for building the time series and inferring its frequency.
  /// [timeSeriesIdColumnNames] The names of columns used to group a timeseries. It can be used to create multiple series.
  /// [useStl] Configure STL Decomposition of the time-series target column.
  new({
    this.countryOrRegionForHolidays,
    this.cvStepSize,
    pulumi.Input<dynamic>? featureLags,
    this.forecastHorizon,
    this.frequency,
    this.seasonality,
    pulumi.Input<dynamic>? shortSeriesHandlingConfig,
    pulumi.Input<dynamic>? targetAggregateFunction,
    this.targetLags,
    this.targetRollingWindowSize,
    this.timeColumnName,
    this.timeSeriesIdColumnNames,
    pulumi.Input<dynamic>? useStl,
  }) : featureLags = featureLags ?? pulumi.Input.fromValue('None'),
       shortSeriesHandlingConfig =
           shortSeriesHandlingConfig ?? pulumi.Input.fromValue('Auto'),
       targetAggregateFunction =
           targetAggregateFunction ?? pulumi.Input.fromValue('None'),
       useStl = useStl ?? pulumi.Input.fromValue('None');

  /// Typed view of [forecastHorizon].
  pulumi.Output<ForecastingSettingsForecastHorizonUnion?>?
  get forecastHorizonValue => switch (forecastHorizon) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ForecastingSettingsForecastHorizonUnion?>(
        input,
        (value) => value == null
            ? null
            : ForecastingSettingsForecastHorizonUnion.fromValue(value),
      ),
  };

  /// Typed view of [seasonality].
  pulumi.Output<ForecastingSettingsSeasonalityUnion?>? get seasonalityValue =>
      switch (seasonality) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<ForecastingSettingsSeasonalityUnion?>(
            input,
            (value) => value == null
                ? null
                : ForecastingSettingsSeasonalityUnion.fromValue(value),
          ),
      };

  /// Typed view of [targetLags].
  pulumi.Output<ForecastingSettingsTargetLagsUnion?>? get targetLagsValue =>
      switch (targetLags) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<ForecastingSettingsTargetLagsUnion?>(
            input,
            (value) => value == null
                ? null
                : ForecastingSettingsTargetLagsUnion.fromValue(value),
          ),
      };

  /// Typed view of [targetRollingWindowSize].
  pulumi.Output<ForecastingSettingsTargetRollingWindowSizeUnion?>?
  get targetRollingWindowSizeValue => switch (targetRollingWindowSize) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ForecastingSettingsTargetRollingWindowSizeUnion?>(
        input,
        (value) => value == null
            ? null
            : ForecastingSettingsTargetRollingWindowSizeUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'countryOrRegionForHolidays': ?countryOrRegionForHolidays,
      'cvStepSize': ?cvStepSize,
      'featureLags': ?featureLags,
      'forecastHorizon': ?forecastHorizon,
      'frequency': ?frequency,
      'seasonality': ?seasonality,
      'shortSeriesHandlingConfig': ?shortSeriesHandlingConfig,
      'targetAggregateFunction': ?targetAggregateFunction,
      'targetLags': ?targetLags,
      'targetRollingWindowSize': ?targetRollingWindowSize,
      'timeColumnName': ?timeColumnName,
      'timeSeriesIdColumnNames': ?timeSeriesIdColumnNames,
      'useStl': ?useStl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      countryOrRegionForHolidays: pulumi.decodeOptionalInput(
        map['countryOrRegionForHolidays'],
        pulumi.decodeString,
      ),
      cvStepSize: pulumi.decodeOptionalInput(
        map['cvStepSize'],
        pulumi.decodeInt,
      ),
      featureLags: pulumi.decodeOptionalInput(
        map['featureLags'],
        (value) => value,
      ),
      forecastHorizon: pulumi.decodeOptionalInput(
        map['forecastHorizon'],
        (value) => value,
      ),
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      seasonality: pulumi.decodeOptionalInput(
        map['seasonality'],
        (value) => value,
      ),
      shortSeriesHandlingConfig: pulumi.decodeOptionalInput(
        map['shortSeriesHandlingConfig'],
        (value) => value,
      ),
      targetAggregateFunction: pulumi.decodeOptionalInput(
        map['targetAggregateFunction'],
        (value) => value,
      ),
      targetLags: pulumi.decodeOptionalInput(
        map['targetLags'],
        (value) => value,
      ),
      targetRollingWindowSize: pulumi.decodeOptionalInput(
        map['targetRollingWindowSize'],
        (value) => value,
      ),
      timeColumnName: pulumi.decodeOptionalInput(
        map['timeColumnName'],
        pulumi.decodeString,
      ),
      timeSeriesIdColumnNames: pulumi.decodeOptionalInput(
        map['timeSeriesIdColumnNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      useStl: pulumi.decodeOptionalInput(map['useStl'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'mode' wire property.
sealed class ForecastingSettingsForecastHorizonUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ForecastingSettingsForecastHorizonUnion item => item,
    AutoForecastHorizon item =>
      ForecastingSettingsForecastHorizonUnionAsAutoForecastHorizon(item),
    CustomForecastHorizon item =>
      ForecastingSettingsForecastHorizonUnionAsCustomForecastHorizon(item),
    Map map => pulumi.decodeObject(
      map,
      ForecastingSettingsForecastHorizonUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ForecastingSettingsForecastHorizonUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['mode']) {
    'Auto' => ForecastingSettingsForecastHorizonUnionAsAutoForecastHorizon(
      AutoForecastHorizon.fromMap(map),
    ),
    'Custom' => ForecastingSettingsForecastHorizonUnionAsCustomForecastHorizon(
      CustomForecastHorizon.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ForecastingSettingsForecastHorizonUnion discriminator',
    ),
  };
}

final class const ForecastingSettingsForecastHorizonUnionAsAutoForecastHorizon(
  final AutoForecastHorizon value,
) extends ForecastingSettingsForecastHorizonUnion {
  @override
  Map<String, dynamic> toMap() => {'mode': 'Auto', ...value.toMap()};
}

final class const ForecastingSettingsForecastHorizonUnionAsCustomForecastHorizon(
  final CustomForecastHorizon value,
) extends ForecastingSettingsForecastHorizonUnion {
  @override
  Map<String, dynamic> toMap() => {'mode': 'Custom', ...value.toMap()};
}

/// Typed variants selected by the 'mode' wire property.
sealed class ForecastingSettingsSeasonalityUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ForecastingSettingsSeasonalityUnion item => item,
    AutoSeasonality item =>
      ForecastingSettingsSeasonalityUnionAsAutoSeasonality(item),
    CustomSeasonality item =>
      ForecastingSettingsSeasonalityUnionAsCustomSeasonality(item),
    Map map => pulumi.decodeObject(
      map,
      ForecastingSettingsSeasonalityUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ForecastingSettingsSeasonalityUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['mode']) {
    'Auto' => ForecastingSettingsSeasonalityUnionAsAutoSeasonality(
      AutoSeasonality.fromMap(map),
    ),
    'Custom' => ForecastingSettingsSeasonalityUnionAsCustomSeasonality(
      CustomSeasonality.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ForecastingSettingsSeasonalityUnion discriminator',
    ),
  };
}

final class const ForecastingSettingsSeasonalityUnionAsAutoSeasonality(
  final AutoSeasonality value,
) extends ForecastingSettingsSeasonalityUnion {
  @override
  Map<String, dynamic> toMap() => {'mode': 'Auto', ...value.toMap()};
}

final class const ForecastingSettingsSeasonalityUnionAsCustomSeasonality(
  final CustomSeasonality value,
) extends ForecastingSettingsSeasonalityUnion {
  @override
  Map<String, dynamic> toMap() => {'mode': 'Custom', ...value.toMap()};
}

/// Typed variants selected by the 'mode' wire property.
sealed class ForecastingSettingsTargetLagsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ForecastingSettingsTargetLagsUnion item => item,
    AutoTargetLags item => ForecastingSettingsTargetLagsUnionAsAutoTargetLags(
      item,
    ),
    CustomTargetLags item =>
      ForecastingSettingsTargetLagsUnionAsCustomTargetLags(item),
    Map map => pulumi.decodeObject(
      map,
      ForecastingSettingsTargetLagsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ForecastingSettingsTargetLagsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['mode']) {
    'Auto' => ForecastingSettingsTargetLagsUnionAsAutoTargetLags(
      AutoTargetLags.fromMap(map),
    ),
    'Custom' => ForecastingSettingsTargetLagsUnionAsCustomTargetLags(
      CustomTargetLags.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ForecastingSettingsTargetLagsUnion discriminator',
    ),
  };
}

final class const ForecastingSettingsTargetLagsUnionAsAutoTargetLags(
  final AutoTargetLags value,
) extends ForecastingSettingsTargetLagsUnion {
  @override
  Map<String, dynamic> toMap() => {'mode': 'Auto', ...value.toMap()};
}

final class const ForecastingSettingsTargetLagsUnionAsCustomTargetLags(
  final CustomTargetLags value,
) extends ForecastingSettingsTargetLagsUnion {
  @override
  Map<String, dynamic> toMap() => {'mode': 'Custom', ...value.toMap()};
}

/// Typed variants selected by the 'mode' wire property.
sealed class ForecastingSettingsTargetRollingWindowSizeUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ForecastingSettingsTargetRollingWindowSizeUnion item => item,
    AutoTargetRollingWindowSize item =>
      ForecastingSettingsTargetRollingWindowSizeUnionAsAutoTargetRollingWindowSize(
        item,
      ),
    CustomTargetRollingWindowSize item =>
      ForecastingSettingsTargetRollingWindowSizeUnionAsCustomTargetRollingWindowSize(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ForecastingSettingsTargetRollingWindowSizeUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ForecastingSettingsTargetRollingWindowSizeUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['mode']) {
    'Auto' =>
      ForecastingSettingsTargetRollingWindowSizeUnionAsAutoTargetRollingWindowSize(
        AutoTargetRollingWindowSize.fromMap(map),
      ),
    'Custom' =>
      ForecastingSettingsTargetRollingWindowSizeUnionAsCustomTargetRollingWindowSize(
        CustomTargetRollingWindowSize.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ForecastingSettingsTargetRollingWindowSizeUnion discriminator',
    ),
  };
}

final class const ForecastingSettingsTargetRollingWindowSizeUnionAsAutoTargetRollingWindowSize(
  final AutoTargetRollingWindowSize value,
) extends ForecastingSettingsTargetRollingWindowSizeUnion {
  @override
  Map<String, dynamic> toMap() => {'mode': 'Auto', ...value.toMap()};
}

final class const ForecastingSettingsTargetRollingWindowSizeUnionAsCustomTargetRollingWindowSize(
  final CustomTargetRollingWindowSize value,
) extends ForecastingSettingsTargetRollingWindowSizeUnion {
  @override
  Map<String, dynamic> toMap() => {'mode': 'Custom', ...value.toMap()};
}
