class OrderCounts {
    OrderCounts({
         this.errorcode,
         this.errormessage,
         this.data,
    });

    final int? errorcode;
    final String? errormessage;
    final Data? data;

    factory OrderCounts.fromJson(Map<String, dynamic> json){ 
        return OrderCounts(
            errorcode: json["errorcode"],
            errormessage: json["errormessage"],
            data: json["data"] == null ? null : Data.fromJson(json["data"]),
        );
    }

    Map<String, dynamic> toJson() => {
        "errorcode": errorcode,
        "errormessage": errormessage,
        "data": data?.toJson(),
    };

}

class Data {
    Data({
         this.pending,
         this.progress,
         this.completed,
         this.cancelled,
         this.confirmed,
         this.delivered,
         this.returned,
         this.notifications,
    });

    final int? pending;
    final int? progress;
    final int? completed;
    final int? cancelled;
    final int? confirmed;
    final int? delivered;
    final int? returned;
    final int? notifications;

    factory Data.fromJson(Map<String, dynamic> json){ 
        return Data(
            pending: json["pending"],
            progress: json["progress"],
            completed: json["completed"],
            cancelled: json["cancelled"],
            confirmed: json["confirmed"],
            delivered: json["delivered"],
            returned: json["returned"],
            notifications: json["notifications"],
        );
    }

    Map<String, dynamic> toJson() => {
        "pending": pending,
        "progress": progress,
        "completed": completed,
        "cancelled": cancelled,
        "confirmed": confirmed,
        "delivered": delivered,
        "returned": returned,
        "notifications": notifications,
    };

}
