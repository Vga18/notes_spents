class SpentsModel{
  final String? id;
  final String userId;
  final String title;
  final double? volume;
  final double amount;

  SpentsModel({
    this.id,
    required this.userId,
    required this.title,
    this.volume,
    required this.amount,
  });

  factory SpentsModel.fromJson(Map<String, dynamic>json){
    return SpentsModel(id: json["id"].toString(),
        userId: json["user_id"].toString(),
        title: json["title"].toString(),
        volume: json["volume"].toDouble(),
        amount: json["amount"].toDouble());
  }
  Map<String, dynamic> toJson(){
    return{
      if(id != null) 'id':id,
      'user_id': userId,
      'title': title,
      'volume': volume,
      'amount': amount,
    };
  }

  copywith({
    String? id,
    String? userId,
    String? title,
    double? volume,
    double? amount,
  }){
    return SpentsModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      volume: volume ?? this.volume,
      amount: amount ?? this.amount,
    );
  }
}