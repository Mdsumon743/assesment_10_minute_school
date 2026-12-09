// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeRetryAction {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeRetryAction);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NoticeRetryAction()';
}


}

/// @nodoc
class $NoticeRetryActionCopyWith<$Res>  {
$NoticeRetryActionCopyWith(NoticeRetryAction _, $Res Function(NoticeRetryAction) __);
}


/// Adds pattern-matching-related methods to [NoticeRetryAction].
extension NoticeRetryActionPatterns on NoticeRetryAction {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RetryMarkSingleRead value)?  markSingleRead,TResult Function( RetryMarkAllRead value)?  markAllRead,TResult Function( RetrySetStatus value)?  setStatus,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RetryMarkSingleRead() when markSingleRead != null:
return markSingleRead(_that);case RetryMarkAllRead() when markAllRead != null:
return markAllRead(_that);case RetrySetStatus() when setStatus != null:
return setStatus(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RetryMarkSingleRead value)  markSingleRead,required TResult Function( RetryMarkAllRead value)  markAllRead,required TResult Function( RetrySetStatus value)  setStatus,}){
final _that = this;
switch (_that) {
case RetryMarkSingleRead():
return markSingleRead(_that);case RetryMarkAllRead():
return markAllRead(_that);case RetrySetStatus():
return setStatus(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RetryMarkSingleRead value)?  markSingleRead,TResult? Function( RetryMarkAllRead value)?  markAllRead,TResult? Function( RetrySetStatus value)?  setStatus,}){
final _that = this;
switch (_that) {
case RetryMarkSingleRead() when markSingleRead != null:
return markSingleRead(_that);case RetryMarkAllRead() when markAllRead != null:
return markAllRead(_that);case RetrySetStatus() when setStatus != null:
return setStatus(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String noticeId)?  markSingleRead,TResult Function()?  markAllRead,TResult Function( String noticeId,  bool isRead)?  setStatus,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RetryMarkSingleRead() when markSingleRead != null:
return markSingleRead(_that.noticeId);case RetryMarkAllRead() when markAllRead != null:
return markAllRead();case RetrySetStatus() when setStatus != null:
return setStatus(_that.noticeId,_that.isRead);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String noticeId)  markSingleRead,required TResult Function()  markAllRead,required TResult Function( String noticeId,  bool isRead)  setStatus,}) {final _that = this;
switch (_that) {
case RetryMarkSingleRead():
return markSingleRead(_that.noticeId);case RetryMarkAllRead():
return markAllRead();case RetrySetStatus():
return setStatus(_that.noticeId,_that.isRead);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String noticeId)?  markSingleRead,TResult? Function()?  markAllRead,TResult? Function( String noticeId,  bool isRead)?  setStatus,}) {final _that = this;
switch (_that) {
case RetryMarkSingleRead() when markSingleRead != null:
return markSingleRead(_that.noticeId);case RetryMarkAllRead() when markAllRead != null:
return markAllRead();case RetrySetStatus() when setStatus != null:
return setStatus(_that.noticeId,_that.isRead);case _:
  return null;

}
}

}

/// @nodoc


class RetryMarkSingleRead implements NoticeRetryAction {
  const RetryMarkSingleRead(this.noticeId);
  

 final  String noticeId;

/// Create a copy of NoticeRetryAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RetryMarkSingleReadCopyWith<RetryMarkSingleRead> get copyWith => _$RetryMarkSingleReadCopyWithImpl<RetryMarkSingleRead>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RetryMarkSingleRead&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,noticeId);
}

@override
String toString() {
    return 'NoticeRetryAction.markSingleRead(noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class $RetryMarkSingleReadCopyWith<$Res> implements $NoticeRetryActionCopyWith<$Res> {
  factory $RetryMarkSingleReadCopyWith(RetryMarkSingleRead value, $Res Function(RetryMarkSingleRead) _then) = _$RetryMarkSingleReadCopyWithImpl;
@useResult
$Res call({
 String noticeId
});




}
/// @nodoc
class _$RetryMarkSingleReadCopyWithImpl<$Res>
    implements $RetryMarkSingleReadCopyWith<$Res> {
  _$RetryMarkSingleReadCopyWithImpl(this._self, this._then);

  final RetryMarkSingleRead _self;
  final $Res Function(RetryMarkSingleRead) _then;

/// Create a copy of NoticeRetryAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noticeId = null,}) {
  return _then(RetryMarkSingleRead(
null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RetryMarkAllRead implements NoticeRetryAction {
  const RetryMarkAllRead();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RetryMarkAllRead);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NoticeRetryAction.markAllRead()';
}


}




/// @nodoc


class RetrySetStatus implements NoticeRetryAction {
  const RetrySetStatus({required this.noticeId, required this.isRead});
  

 final  String noticeId;
 final  bool isRead;

/// Create a copy of NoticeRetryAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RetrySetStatusCopyWith<RetrySetStatus> get copyWith => _$RetrySetStatusCopyWithImpl<RetrySetStatus>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RetrySetStatus&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.isRead, isRead) || other.isRead == isRead));
}


@override
int get hashCode {
    return Object.hash(runtimeType,noticeId,isRead);
}

@override
String toString() {
    return 'NoticeRetryAction.setStatus(noticeId: $noticeId, isRead: $isRead)';
}


}

/// @nodoc
abstract mixin class $RetrySetStatusCopyWith<$Res> implements $NoticeRetryActionCopyWith<$Res> {
  factory $RetrySetStatusCopyWith(RetrySetStatus value, $Res Function(RetrySetStatus) _then) = _$RetrySetStatusCopyWithImpl;
@useResult
$Res call({
 String noticeId, bool isRead
});




}
/// @nodoc
class _$RetrySetStatusCopyWithImpl<$Res>
    implements $RetrySetStatusCopyWith<$Res> {
  _$RetrySetStatusCopyWithImpl(this._self, this._then);

  final RetrySetStatus _self;
  final $Res Function(RetrySetStatus) _then;

/// Create a copy of NoticeRetryAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noticeId = null,Object? isRead = null,}) {
  return _then(RetrySetStatus(
noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$NoticeFeedbackEvent {

 int get eventId; String get messageKey;
/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<NoticeFeedbackEvent> get copyWith => _$NoticeFeedbackEventCopyWithImpl<NoticeFeedbackEvent>(this as NoticeFeedbackEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeFeedbackEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeFeedbackEvent&&(identical(other.eventId, _this.eventId) || other.eventId == _this.eventId)&&(identical(other.messageKey, _this.messageKey) || other.messageKey == _this.messageKey));
}


@override
int get hashCode {
  final _this = this as NoticeFeedbackEvent;
  return Object.hash(runtimeType,_this.eventId,_this.messageKey);
}

@override
String toString() {
  final _this = this as NoticeFeedbackEvent;
  return 'NoticeFeedbackEvent(eventId: ${_this.eventId}, messageKey: ${_this.messageKey})';
}


}

/// @nodoc
abstract mixin class $NoticeFeedbackEventCopyWith<$Res>  {
  factory $NoticeFeedbackEventCopyWith(NoticeFeedbackEvent value, $Res Function(NoticeFeedbackEvent) _then) = _$NoticeFeedbackEventCopyWithImpl;
@useResult
$Res call({
 int eventId, String messageKey
});




}
/// @nodoc
class _$NoticeFeedbackEventCopyWithImpl<$Res>
    implements $NoticeFeedbackEventCopyWith<$Res> {
  _$NoticeFeedbackEventCopyWithImpl(this._self, this._then);

  final NoticeFeedbackEvent _self;
  final $Res Function(NoticeFeedbackEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,Object? messageKey = null,}) {
  return _then(_self.copyWith(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,messageKey: null == messageKey ? _self.messageKey : messageKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeFeedbackEvent].
extension NoticeFeedbackEventPatterns on NoticeFeedbackEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SaveFailedFeedbackEvent value)?  saveFailed,TResult Function( StatusSwipedFeedbackEvent value)?  statusSwiped,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SaveFailedFeedbackEvent() when saveFailed != null:
return saveFailed(_that);case StatusSwipedFeedbackEvent() when statusSwiped != null:
return statusSwiped(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SaveFailedFeedbackEvent value)  saveFailed,required TResult Function( StatusSwipedFeedbackEvent value)  statusSwiped,}){
final _that = this;
switch (_that) {
case SaveFailedFeedbackEvent():
return saveFailed(_that);case StatusSwipedFeedbackEvent():
return statusSwiped(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SaveFailedFeedbackEvent value)?  saveFailed,TResult? Function( StatusSwipedFeedbackEvent value)?  statusSwiped,}){
final _that = this;
switch (_that) {
case SaveFailedFeedbackEvent() when saveFailed != null:
return saveFailed(_that);case StatusSwipedFeedbackEvent() when statusSwiped != null:
return statusSwiped(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int eventId,  String messageKey,  NoticeRetryAction retryAction)?  saveFailed,TResult Function( int eventId,  String messageKey,  String noticeId,  bool previousIsRead)?  statusSwiped,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SaveFailedFeedbackEvent() when saveFailed != null:
return saveFailed(_that.eventId,_that.messageKey,_that.retryAction);case StatusSwipedFeedbackEvent() when statusSwiped != null:
return statusSwiped(_that.eventId,_that.messageKey,_that.noticeId,_that.previousIsRead);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int eventId,  String messageKey,  NoticeRetryAction retryAction)  saveFailed,required TResult Function( int eventId,  String messageKey,  String noticeId,  bool previousIsRead)  statusSwiped,}) {final _that = this;
switch (_that) {
case SaveFailedFeedbackEvent():
return saveFailed(_that.eventId,_that.messageKey,_that.retryAction);case StatusSwipedFeedbackEvent():
return statusSwiped(_that.eventId,_that.messageKey,_that.noticeId,_that.previousIsRead);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int eventId,  String messageKey,  NoticeRetryAction retryAction)?  saveFailed,TResult? Function( int eventId,  String messageKey,  String noticeId,  bool previousIsRead)?  statusSwiped,}) {final _that = this;
switch (_that) {
case SaveFailedFeedbackEvent() when saveFailed != null:
return saveFailed(_that.eventId,_that.messageKey,_that.retryAction);case StatusSwipedFeedbackEvent() when statusSwiped != null:
return statusSwiped(_that.eventId,_that.messageKey,_that.noticeId,_that.previousIsRead);case _:
  return null;

}
}

}

/// @nodoc


class SaveFailedFeedbackEvent implements NoticeFeedbackEvent {
  const SaveFailedFeedbackEvent({required this.eventId, required this.messageKey, required this.retryAction});
  

@override final  int eventId;
@override final  String messageKey;
 final  NoticeRetryAction retryAction;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveFailedFeedbackEventCopyWith<SaveFailedFeedbackEvent> get copyWith => _$SaveFailedFeedbackEventCopyWithImpl<SaveFailedFeedbackEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveFailedFeedbackEvent&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.messageKey, messageKey) || other.messageKey == messageKey)&&(identical(other.retryAction, retryAction) || other.retryAction == retryAction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,eventId,messageKey,retryAction);
}

@override
String toString() {
    return 'NoticeFeedbackEvent.saveFailed(eventId: $eventId, messageKey: $messageKey, retryAction: $retryAction)';
}


}

/// @nodoc
abstract mixin class $SaveFailedFeedbackEventCopyWith<$Res> implements $NoticeFeedbackEventCopyWith<$Res> {
  factory $SaveFailedFeedbackEventCopyWith(SaveFailedFeedbackEvent value, $Res Function(SaveFailedFeedbackEvent) _then) = _$SaveFailedFeedbackEventCopyWithImpl;
@override @useResult
$Res call({
 int eventId, String messageKey, NoticeRetryAction retryAction
});


$NoticeRetryActionCopyWith<$Res> get retryAction;

}
/// @nodoc
class _$SaveFailedFeedbackEventCopyWithImpl<$Res>
    implements $SaveFailedFeedbackEventCopyWith<$Res> {
  _$SaveFailedFeedbackEventCopyWithImpl(this._self, this._then);

  final SaveFailedFeedbackEvent _self;
  final $Res Function(SaveFailedFeedbackEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? messageKey = null,Object? retryAction = null,}) {
  return _then(SaveFailedFeedbackEvent(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,messageKey: null == messageKey ? _self.messageKey : messageKey // ignore: cast_nullable_to_non_nullable
as String,retryAction: null == retryAction ? _self.retryAction : retryAction // ignore: cast_nullable_to_non_nullable
as NoticeRetryAction,
  ));
}

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeRetryActionCopyWith<$Res> get retryAction {
  
  return $NoticeRetryActionCopyWith<$Res>(_self.retryAction, (value) {
    return _then(_self.copyWith(retryAction: value));
  });
}
}

/// @nodoc


class StatusSwipedFeedbackEvent implements NoticeFeedbackEvent {
  const StatusSwipedFeedbackEvent({required this.eventId, required this.messageKey, required this.noticeId, required this.previousIsRead});
  

@override final  int eventId;
@override final  String messageKey;
 final  String noticeId;
 final  bool previousIsRead;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatusSwipedFeedbackEventCopyWith<StatusSwipedFeedbackEvent> get copyWith => _$StatusSwipedFeedbackEventCopyWithImpl<StatusSwipedFeedbackEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StatusSwipedFeedbackEvent&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.messageKey, messageKey) || other.messageKey == messageKey)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.previousIsRead, previousIsRead) || other.previousIsRead == previousIsRead));
}


@override
int get hashCode {
    return Object.hash(runtimeType,eventId,messageKey,noticeId,previousIsRead);
}

@override
String toString() {
    return 'NoticeFeedbackEvent.statusSwiped(eventId: $eventId, messageKey: $messageKey, noticeId: $noticeId, previousIsRead: $previousIsRead)';
}


}

/// @nodoc
abstract mixin class $StatusSwipedFeedbackEventCopyWith<$Res> implements $NoticeFeedbackEventCopyWith<$Res> {
  factory $StatusSwipedFeedbackEventCopyWith(StatusSwipedFeedbackEvent value, $Res Function(StatusSwipedFeedbackEvent) _then) = _$StatusSwipedFeedbackEventCopyWithImpl;
@override @useResult
$Res call({
 int eventId, String messageKey, String noticeId, bool previousIsRead
});




}
/// @nodoc
class _$StatusSwipedFeedbackEventCopyWithImpl<$Res>
    implements $StatusSwipedFeedbackEventCopyWith<$Res> {
  _$StatusSwipedFeedbackEventCopyWithImpl(this._self, this._then);

  final StatusSwipedFeedbackEvent _self;
  final $Res Function(StatusSwipedFeedbackEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? messageKey = null,Object? noticeId = null,Object? previousIsRead = null,}) {
  return _then(StatusSwipedFeedbackEvent(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,messageKey: null == messageKey ? _self.messageKey : messageKey // ignore: cast_nullable_to_non_nullable
as String,noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,previousIsRead: null == previousIsRead ? _self.previousIsRead : previousIsRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$NoticesBoardState {

 bool get isInitialLoading; bool get isRefreshing; List<Notice> get notices; NoticeFilter get activeFilter; String? get expandedNoticeId; Set<String> get pendingNoticeIds; bool get isMarkingAllRead; NoticeFailure? get loadError; NoticeFeedbackEvent? get feedbackEvent;
/// Create a copy of NoticesBoardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesBoardStateCopyWith<NoticesBoardState> get copyWith => _$NoticesBoardStateCopyWithImpl<NoticesBoardState>(this as NoticesBoardState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticesBoardState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesBoardState&&(identical(other.isInitialLoading, _this.isInitialLoading) || other.isInitialLoading == _this.isInitialLoading)&&(identical(other.isRefreshing, _this.isRefreshing) || other.isRefreshing == _this.isRefreshing)&&const DeepCollectionEquality().equals(other.notices, _this.notices)&&(identical(other.activeFilter, _this.activeFilter) || other.activeFilter == _this.activeFilter)&&(identical(other.expandedNoticeId, _this.expandedNoticeId) || other.expandedNoticeId == _this.expandedNoticeId)&&const DeepCollectionEquality().equals(other.pendingNoticeIds, _this.pendingNoticeIds)&&(identical(other.isMarkingAllRead, _this.isMarkingAllRead) || other.isMarkingAllRead == _this.isMarkingAllRead)&&(identical(other.loadError, _this.loadError) || other.loadError == _this.loadError)&&(identical(other.feedbackEvent, _this.feedbackEvent) || other.feedbackEvent == _this.feedbackEvent));
}


@override
int get hashCode {
  final _this = this as NoticesBoardState;
  return Object.hash(runtimeType,_this.isInitialLoading,_this.isRefreshing,const DeepCollectionEquality().hash(_this.notices),_this.activeFilter,_this.expandedNoticeId,const DeepCollectionEquality().hash(_this.pendingNoticeIds),_this.isMarkingAllRead,_this.loadError,_this.feedbackEvent);
}

@override
String toString() {
  final _this = this as NoticesBoardState;
  return 'NoticesBoardState(isInitialLoading: ${_this.isInitialLoading}, isRefreshing: ${_this.isRefreshing}, notices: ${_this.notices}, activeFilter: ${_this.activeFilter}, expandedNoticeId: ${_this.expandedNoticeId}, pendingNoticeIds: ${_this.pendingNoticeIds}, isMarkingAllRead: ${_this.isMarkingAllRead}, loadError: ${_this.loadError}, feedbackEvent: ${_this.feedbackEvent})';
}


}

/// @nodoc
abstract mixin class $NoticesBoardStateCopyWith<$Res>  {
  factory $NoticesBoardStateCopyWith(NoticesBoardState value, $Res Function(NoticesBoardState) _then) = _$NoticesBoardStateCopyWithImpl;
@useResult
$Res call({
 bool isInitialLoading, bool isRefreshing, List<Notice> notices, NoticeFilter activeFilter, String? expandedNoticeId, Set<String> pendingNoticeIds, bool isMarkingAllRead, NoticeFailure? loadError, NoticeFeedbackEvent? feedbackEvent
});


$NoticeFailureCopyWith<$Res>? get loadError;$NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent;

}
/// @nodoc
class _$NoticesBoardStateCopyWithImpl<$Res>
    implements $NoticesBoardStateCopyWith<$Res> {
  _$NoticesBoardStateCopyWithImpl(this._self, this._then);

  final NoticesBoardState _self;
  final $Res Function(NoticesBoardState) _then;

/// Create a copy of NoticesBoardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isInitialLoading = null,Object? isRefreshing = null,Object? notices = null,Object? activeFilter = null,Object? expandedNoticeId = freezed,Object? pendingNoticeIds = null,Object? isMarkingAllRead = null,Object? loadError = freezed,Object? feedbackEvent = freezed,}) {
  return _then(NoticesBoardState(
isInitialLoading: null == isInitialLoading ? _self.isInitialLoading : isInitialLoading // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,activeFilter: null == activeFilter ? _self.activeFilter : activeFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedNoticeId: freezed == expandedNoticeId ? _self.expandedNoticeId : expandedNoticeId // ignore: cast_nullable_to_non_nullable
as String?,pendingNoticeIds: null == pendingNoticeIds ? _self.pendingNoticeIds : pendingNoticeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,loadError: freezed == loadError ? _self.loadError : loadError // ignore: cast_nullable_to_non_nullable
as NoticeFailure?,feedbackEvent: freezed == feedbackEvent ? _self.feedbackEvent : feedbackEvent // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackEvent?,
  ));
}
/// Create a copy of NoticesBoardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFailureCopyWith<$Res>? get loadError {
    if (_self.loadError == null) {
    return null;
  }

  return $NoticeFailureCopyWith<$Res>(_self.loadError!, (value) {
    return _then(_self.copyWith(loadError: value));
  });
}/// Create a copy of NoticesBoardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent {
    if (_self.feedbackEvent == null) {
    return null;
  }

  return $NoticeFeedbackEventCopyWith<$Res>(_self.feedbackEvent!, (value) {
    return _then(_self.copyWith(feedbackEvent: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticesBoardState].
extension NoticesBoardStatePatterns on NoticesBoardState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesBoardState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesBoardState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesBoardState value)  $default,){
final _that = this;
switch (_that) {
case _NoticesBoardState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesBoardState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesBoardState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isInitialLoading,  bool isRefreshing,  List<Notice> notices,  NoticeFilter activeFilter,  String? expandedNoticeId,  Set<String> pendingNoticeIds,  bool isMarkingAllRead,  NoticeFailure? loadError,  NoticeFeedbackEvent? feedbackEvent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesBoardState() when $default != null:
return $default(_that.isInitialLoading,_that.isRefreshing,_that.notices,_that.activeFilter,_that.expandedNoticeId,_that.pendingNoticeIds,_that.isMarkingAllRead,_that.loadError,_that.feedbackEvent);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isInitialLoading,  bool isRefreshing,  List<Notice> notices,  NoticeFilter activeFilter,  String? expandedNoticeId,  Set<String> pendingNoticeIds,  bool isMarkingAllRead,  NoticeFailure? loadError,  NoticeFeedbackEvent? feedbackEvent)  $default,) {final _that = this;
switch (_that) {
case _NoticesBoardState():
return $default(_that.isInitialLoading,_that.isRefreshing,_that.notices,_that.activeFilter,_that.expandedNoticeId,_that.pendingNoticeIds,_that.isMarkingAllRead,_that.loadError,_that.feedbackEvent);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isInitialLoading,  bool isRefreshing,  List<Notice> notices,  NoticeFilter activeFilter,  String? expandedNoticeId,  Set<String> pendingNoticeIds,  bool isMarkingAllRead,  NoticeFailure? loadError,  NoticeFeedbackEvent? feedbackEvent)?  $default,) {final _that = this;
switch (_that) {
case _NoticesBoardState() when $default != null:
return $default(_that.isInitialLoading,_that.isRefreshing,_that.notices,_that.activeFilter,_that.expandedNoticeId,_that.pendingNoticeIds,_that.isMarkingAllRead,_that.loadError,_that.feedbackEvent);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesBoardState extends NoticesBoardState {
  const _NoticesBoardState({this.isInitialLoading = true, this.isRefreshing = false,  List<Notice> notices = const <Notice>[], this.activeFilter = NoticeFilter.all, this.expandedNoticeId,  Set<String> pendingNoticeIds = const <String>{}, this.isMarkingAllRead = false, this.loadError, this.feedbackEvent}): _notices = notices,_pendingNoticeIds = pendingNoticeIds,super._();
  

@override@JsonKey() final  bool isInitialLoading;
@override@JsonKey() final  bool isRefreshing;
 final  List<Notice> _notices;
@override@JsonKey() List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override@JsonKey() final  NoticeFilter activeFilter;
@override final  String? expandedNoticeId;
 final  Set<String> _pendingNoticeIds;
@override@JsonKey() Set<String> get pendingNoticeIds {
  if (_pendingNoticeIds is EqualUnmodifiableSetView) return _pendingNoticeIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pendingNoticeIds);
}

@override@JsonKey() final  bool isMarkingAllRead;
@override final  NoticeFailure? loadError;
@override final  NoticeFeedbackEvent? feedbackEvent;

/// Create a copy of NoticesBoardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesBoardStateCopyWith<_NoticesBoardState> get copyWith => __$NoticesBoardStateCopyWithImpl<_NoticesBoardState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesBoardState&&(identical(other.isInitialLoading, isInitialLoading) || other.isInitialLoading == isInitialLoading)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&const DeepCollectionEquality().equals(other.notices, _notices)&&(identical(other.activeFilter, activeFilter) || other.activeFilter == activeFilter)&&(identical(other.expandedNoticeId, expandedNoticeId) || other.expandedNoticeId == expandedNoticeId)&&const DeepCollectionEquality().equals(other.pendingNoticeIds, _pendingNoticeIds)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead)&&(identical(other.loadError, loadError) || other.loadError == loadError)&&(identical(other.feedbackEvent, feedbackEvent) || other.feedbackEvent == feedbackEvent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isInitialLoading,isRefreshing,const DeepCollectionEquality().hash(_notices),activeFilter,expandedNoticeId,const DeepCollectionEquality().hash(_pendingNoticeIds),isMarkingAllRead,loadError,feedbackEvent);
}

@override
String toString() {
    return 'NoticesBoardState(isInitialLoading: $isInitialLoading, isRefreshing: $isRefreshing, notices: $notices, activeFilter: $activeFilter, expandedNoticeId: $expandedNoticeId, pendingNoticeIds: $pendingNoticeIds, isMarkingAllRead: $isMarkingAllRead, loadError: $loadError, feedbackEvent: $feedbackEvent)';
}


}

/// @nodoc
abstract mixin class _$NoticesBoardStateCopyWith<$Res> implements $NoticesBoardStateCopyWith<$Res> {
  factory _$NoticesBoardStateCopyWith(_NoticesBoardState value, $Res Function(_NoticesBoardState) _then) = __$NoticesBoardStateCopyWithImpl;
@override @useResult
$Res call({
 bool isInitialLoading, bool isRefreshing, List<Notice> notices, NoticeFilter activeFilter, String? expandedNoticeId, Set<String> pendingNoticeIds, bool isMarkingAllRead, NoticeFailure? loadError, NoticeFeedbackEvent? feedbackEvent
});


@override $NoticeFailureCopyWith<$Res>? get loadError;@override $NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent;

}
/// @nodoc
class __$NoticesBoardStateCopyWithImpl<$Res>
    implements _$NoticesBoardStateCopyWith<$Res> {
  __$NoticesBoardStateCopyWithImpl(this._self, this._then);

  final _NoticesBoardState _self;
  final $Res Function(_NoticesBoardState) _then;

/// Create a copy of NoticesBoardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isInitialLoading = null,Object? isRefreshing = null,Object? notices = null,Object? activeFilter = null,Object? expandedNoticeId = freezed,Object? pendingNoticeIds = null,Object? isMarkingAllRead = null,Object? loadError = freezed,Object? feedbackEvent = freezed,}) {
  return _then(_NoticesBoardState(
isInitialLoading: null == isInitialLoading ? _self.isInitialLoading : isInitialLoading // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,activeFilter: null == activeFilter ? _self.activeFilter : activeFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedNoticeId: freezed == expandedNoticeId ? _self.expandedNoticeId : expandedNoticeId // ignore: cast_nullable_to_non_nullable
as String?,pendingNoticeIds: null == pendingNoticeIds ? _self._pendingNoticeIds : pendingNoticeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,loadError: freezed == loadError ? _self.loadError : loadError // ignore: cast_nullable_to_non_nullable
as NoticeFailure?,feedbackEvent: freezed == feedbackEvent ? _self.feedbackEvent : feedbackEvent // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackEvent?,
  ));
}

/// Create a copy of NoticesBoardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFailureCopyWith<$Res>? get loadError {
    if (_self.loadError == null) {
    return null;
  }

  return $NoticeFailureCopyWith<$Res>(_self.loadError!, (value) {
    return _then(_self.copyWith(loadError: value));
  });
}/// Create a copy of NoticesBoardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent {
    if (_self.feedbackEvent == null) {
    return null;
  }

  return $NoticeFeedbackEventCopyWith<$Res>(_self.feedbackEvent!, (value) {
    return _then(_self.copyWith(feedbackEvent: value));
  });
}
}

// dart format on
