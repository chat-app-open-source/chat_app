// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationSettings {
  @HiveField(1)
  bool get messages;
  @HiveField(2)
  bool get groupMessages;
  @HiveField(3)
  bool get calls;
  @HiveField(4)
  bool get mentions;
  @HiveField(5)
  bool get sound;
  @HiveField(6)
  bool get vibration;
  @HiveField(7)
  bool get pushNotifications;

  /// Create a copy of NotificationSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationSettingsCopyWith<NotificationSettings> get copyWith =>
      _$NotificationSettingsCopyWithImpl<NotificationSettings>(
          this as NotificationSettings, _$identity);

  /// Serializes this NotificationSettings to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationSettings &&
            (identical(other.messages, messages) ||
                other.messages == messages) &&
            (identical(other.groupMessages, groupMessages) ||
                other.groupMessages == groupMessages) &&
            (identical(other.calls, calls) || other.calls == calls) &&
            (identical(other.mentions, mentions) ||
                other.mentions == mentions) &&
            (identical(other.sound, sound) || other.sound == sound) &&
            (identical(other.vibration, vibration) ||
                other.vibration == vibration) &&
            (identical(other.pushNotifications, pushNotifications) ||
                other.pushNotifications == pushNotifications));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, messages, groupMessages, calls,
      mentions, sound, vibration, pushNotifications);

  @override
  String toString() {
    return 'NotificationSettings(messages: $messages, groupMessages: $groupMessages, calls: $calls, mentions: $mentions, sound: $sound, vibration: $vibration, pushNotifications: $pushNotifications)';
  }
}

/// @nodoc
abstract mixin class $NotificationSettingsCopyWith<$Res> {
  factory $NotificationSettingsCopyWith(NotificationSettings value,
          $Res Function(NotificationSettings) _then) =
      _$NotificationSettingsCopyWithImpl;
  @useResult
  $Res call(
      {@HiveField(1) bool messages,
      @HiveField(2) bool groupMessages,
      @HiveField(3) bool calls,
      @HiveField(4) bool mentions,
      @HiveField(5) bool sound,
      @HiveField(6) bool vibration,
      @HiveField(7) bool pushNotifications});
}

/// @nodoc
class _$NotificationSettingsCopyWithImpl<$Res>
    implements $NotificationSettingsCopyWith<$Res> {
  _$NotificationSettingsCopyWithImpl(this._self, this._then);

  final NotificationSettings _self;
  final $Res Function(NotificationSettings) _then;

  /// Create a copy of NotificationSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? messages = null,
    Object? groupMessages = null,
    Object? calls = null,
    Object? mentions = null,
    Object? sound = null,
    Object? vibration = null,
    Object? pushNotifications = null,
  }) {
    return _then(_self.copyWith(
      messages: null == messages
          ? _self.messages
          : messages // ignore: cast_nullable_to_non_nullable
              as bool,
      groupMessages: null == groupMessages
          ? _self.groupMessages
          : groupMessages // ignore: cast_nullable_to_non_nullable
              as bool,
      calls: null == calls
          ? _self.calls
          : calls // ignore: cast_nullable_to_non_nullable
              as bool,
      mentions: null == mentions
          ? _self.mentions
          : mentions // ignore: cast_nullable_to_non_nullable
              as bool,
      sound: null == sound
          ? _self.sound
          : sound // ignore: cast_nullable_to_non_nullable
              as bool,
      vibration: null == vibration
          ? _self.vibration
          : vibration // ignore: cast_nullable_to_non_nullable
              as bool,
      pushNotifications: null == pushNotifications
          ? _self.pushNotifications
          : pushNotifications // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveField(0)
class _NotificationSettings implements NotificationSettings {
  _NotificationSettings(
      {@HiveField(1) this.messages = true,
      @HiveField(2) this.groupMessages = true,
      @HiveField(3) this.calls = true,
      @HiveField(4) this.mentions = true,
      @HiveField(5) this.sound = true,
      @HiveField(6) this.vibration = true,
      @HiveField(7) this.pushNotifications = true});
  factory _NotificationSettings.fromJson(Map<String, dynamic> json) =>
      _$NotificationSettingsFromJson(json);

  @override
  @JsonKey()
  @HiveField(1)
  final bool messages;
  @override
  @JsonKey()
  @HiveField(2)
  final bool groupMessages;
  @override
  @JsonKey()
  @HiveField(3)
  final bool calls;
  @override
  @JsonKey()
  @HiveField(4)
  final bool mentions;
  @override
  @JsonKey()
  @HiveField(5)
  final bool sound;
  @override
  @JsonKey()
  @HiveField(6)
  final bool vibration;
  @override
  @JsonKey()
  @HiveField(7)
  final bool pushNotifications;

  /// Create a copy of NotificationSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NotificationSettingsCopyWith<_NotificationSettings> get copyWith =>
      __$NotificationSettingsCopyWithImpl<_NotificationSettings>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$NotificationSettingsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NotificationSettings &&
            (identical(other.messages, messages) ||
                other.messages == messages) &&
            (identical(other.groupMessages, groupMessages) ||
                other.groupMessages == groupMessages) &&
            (identical(other.calls, calls) || other.calls == calls) &&
            (identical(other.mentions, mentions) ||
                other.mentions == mentions) &&
            (identical(other.sound, sound) || other.sound == sound) &&
            (identical(other.vibration, vibration) ||
                other.vibration == vibration) &&
            (identical(other.pushNotifications, pushNotifications) ||
                other.pushNotifications == pushNotifications));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, messages, groupMessages, calls,
      mentions, sound, vibration, pushNotifications);

  @override
  String toString() {
    return 'NotificationSettings(messages: $messages, groupMessages: $groupMessages, calls: $calls, mentions: $mentions, sound: $sound, vibration: $vibration, pushNotifications: $pushNotifications)';
  }
}

/// @nodoc
abstract mixin class _$NotificationSettingsCopyWith<$Res>
    implements $NotificationSettingsCopyWith<$Res> {
  factory _$NotificationSettingsCopyWith(_NotificationSettings value,
          $Res Function(_NotificationSettings) _then) =
      __$NotificationSettingsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@HiveField(1) bool messages,
      @HiveField(2) bool groupMessages,
      @HiveField(3) bool calls,
      @HiveField(4) bool mentions,
      @HiveField(5) bool sound,
      @HiveField(6) bool vibration,
      @HiveField(7) bool pushNotifications});
}

/// @nodoc
class __$NotificationSettingsCopyWithImpl<$Res>
    implements _$NotificationSettingsCopyWith<$Res> {
  __$NotificationSettingsCopyWithImpl(this._self, this._then);

  final _NotificationSettings _self;
  final $Res Function(_NotificationSettings) _then;

  /// Create a copy of NotificationSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? messages = null,
    Object? groupMessages = null,
    Object? calls = null,
    Object? mentions = null,
    Object? sound = null,
    Object? vibration = null,
    Object? pushNotifications = null,
  }) {
    return _then(_NotificationSettings(
      messages: null == messages
          ? _self.messages
          : messages // ignore: cast_nullable_to_non_nullable
              as bool,
      groupMessages: null == groupMessages
          ? _self.groupMessages
          : groupMessages // ignore: cast_nullable_to_non_nullable
              as bool,
      calls: null == calls
          ? _self.calls
          : calls // ignore: cast_nullable_to_non_nullable
              as bool,
      mentions: null == mentions
          ? _self.mentions
          : mentions // ignore: cast_nullable_to_non_nullable
              as bool,
      sound: null == sound
          ? _self.sound
          : sound // ignore: cast_nullable_to_non_nullable
              as bool,
      vibration: null == vibration
          ? _self.vibration
          : vibration // ignore: cast_nullable_to_non_nullable
              as bool,
      pushNotifications: null == pushNotifications
          ? _self.pushNotifications
          : pushNotifications // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
