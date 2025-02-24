import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
// import 'package:video_player/video_player.dart';

extension StringCapitalization on String {
  String get capitalize {
    if (isEmpty) {
      return this;
    }

    List<String> words = split(" ");
    for (int i = 0; i < words.length; i++) {
      if (words[i].isNotEmpty) {
        words[i] = words[i][0].toUpperCase() + words[i].substring(1);
      }
    }
    return words.join(" ");
  }

  String get toCampCode => replaceAll('BINGOCAMPCODE-', '');

  String get addSpaceAfterComma {
    return replaceAll(',', ', ');
  }

  String get toDateTime {
    final date = DateTime.tryParse(this);

    if (date == null) return '';

    return DateFormat('yyy-MM-dd HH:MM:ss').format(date);
  }

  String get toDateString {
    final date = DateTime.tryParse(this);

    if (date == null) return '';

    return DateFormat('dd-MM-yyy').format(date.toLocal());
  }

  String get yyymmdd {
    final date = DateTime.tryParse(this);

    if (date == null) return '';

    return DateFormat('dd-MM-yyy').format(date.toLocal());
  }

  DateTime get toDate {
    DateFormat dateFormat = DateFormat("dd-MM-yyyy");
    return dateFormat.parse(this);
  }

  String get toTime {
    DateFormat format = DateFormat("EEE MMM dd yyyy HH:mm:ss 'GMT'Z");

    final dateTimeString = split(' (')[0];

    DateTime dateTime = format.parse(dateTimeString);

    return DateFormat('hh:mm:ss a').format(dateTime.toLocal());
  }
}

extension DateTimeExtension on DateTime? {
  String string({String? hyphen = '-'}) {
    if (this == null) return "";
    return DateFormat("dd${hyphen}MM${hyphen}yyyy").format(this!);
  }

  DateTime get lastDayInMonth {
    DateTime nextMonth = this!.add(const Duration(days: 30));
    DateTime lastDay = nextMonth.subtract(Duration(days: nextMonth.day));
    return lastDay;
  }

  DateTime get firstDayInMonth {
    return this!.subtract(Duration(days: this!.day - 1));
  }

  bool get isToday {
    if (this == null) {
      return false;
    }
    final today = DateTime.now();
    return this!.day == today.day &&
        this!.month == today.month &&
        this!.year == today.year;
  }

  bool get isTomorrow {
    if (this == null) {
      return false;
    }
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return this!.day == tomorrow.day &&
        this!.month == tomorrow.month &&
        this!.year == tomorrow.year;
  }

  bool isSameDayAs(DateTime other) {
    if (this == null) {
      return false;
    }

    return this!.day == other.day &&
        this!.month == other.month &&
        this!.year == other.year;
  }

  int daysBetween(DateTime to) {
    DateTime from = DateTime(this!.year, this!.month, this!.day);
    to = DateTime(to.year, to.month, to.day);
    return (from.difference(to).inHours / 24).round();
  }

  String get mmmyyyy => DateFormat('MMM yyyy').format(this!);
  String get ymd => DateFormat('yyyy-MM-dd').format(this!);
  String get time => DateFormat('hh:mm a').format(this!.toLocal());

  String get ddmmmyyyy =>
      this != null ? DateFormat('dd-MM-yyyy').format(this!) : '';

  String get toDateTime =>
      this != null ? DateFormat('yyyy-MM-dd hh:mm:ss').format(this!) : '';

  String get cahttedDateTime {
    final DateTime now = DateTime.now();
    final Duration difference = now.difference(this!);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return 'Last Week';
    } else if (difference.inDays < 30) {
      return 'Last Month';
    } else {
      return DateFormat('yyyy/MM/dd').format(
        this!,
      ); // Default to the actual date
    }
  }

  String get delay {
    final DateTime now = DateTime.now();

    if (this != null) {
      final Duration difference = now.difference(this!);

      if (difference.inDays > 1) {
        return '${difference.inDays} Days';
      } else if (difference.inDays == 1) {
        return '${difference.inDays} Day';
      }
      return '${difference.inHours} Hour';
    }
    return '';
  }
}
extension BuildContextX on BuildContext {
  Size get getSize => MediaQuery.sizeOf(this);

  Brightness get brightness => MediaQuery.of(this).platformBrightness;
}
extension TimeX on TimeOfDay {
  String get time {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, hour, minute);
    final format =
        DateFormat.jm(); // 'jm' will format the time in 12-hour format
    return format.format(dt);
  }
}


// extension VideoPlayerValueX on VideoPlayerValue {
//   Duration get totalBuffered {
//     final durationRange = buffered.fold(
//       DurationRange(Duration.zero, Duration.zero),
//       (previousValue, newValue) =>
//           DurationRange(Duration.zero, previousValue.end + newValue.end),
//     );

//     return durationRange.end;
//   }
// }

extension EitherX on Either {
  when({
    required void Function(Left) failure,
    required void Function(Right) success,
  }) {
    fold((l) {
      failure.call(l);
    }, (r) {
      success.call(r);
    });
  }
}

extension IntX on int {
  String get toRank {
    switch (this) {
      case 0:
        return '';

      case 1:
        return '${this}st';

      case 2:
        return '${this}nd';

      case 3:
        return '${this}rd';

      default:
        return '${this}th';
    }
  }

  String get toOrdinal {
    switch (this) {
      case 0:
        return '1st';
      case 1:
        return '2nd';
      case 2:
        return '3rd';
      default:
        return '${this + 1}th';
    }
  }
}

extension ListX on List {
  String get stringify {
    return isNotEmpty
        ? toString().replaceAll('[', '').replaceAll(']', '')
        : 'Global';
  }
}

extension ResponseX on Response {
  get responseData => data['data'];
  get message => data['message'];

  bool get status => statusCode == 200 || statusCode == 201;
}



extension DurationX on Duration {
  Duration difference(Duration value) {
    return this - value;
  }

  /// Returns the formatted minutes (always 2 digits).
  String get minutes {
    final mins = inMinutes % 60; // Ensures minutes reset after 60
    return mins.toString().padLeft(2, '0');
  }

  /// Returns the formatted seconds (always 2 digits).
  String get seconds {
    final secs = inSeconds % 60; // Ensures seconds reset after 60
    return secs.toString().padLeft(2, '0');
  }

  /// Converts the duration to a timer format `mm:ss`.
  String get timer {
    return '$minutes:$seconds';
  }
}
