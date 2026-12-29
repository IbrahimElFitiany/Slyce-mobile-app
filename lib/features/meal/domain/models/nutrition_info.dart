class NutritionInfo {
  
  static const int _calsPer1GProtein = 4;
  static const int _calsPer1GFat = 9;
  static const int _calsPer1GCarbs = 4;

  final double calories;
  final double protein;
  final double totalFat;
  final double saturatedFat;
  final double transFat;
  final double cholesterol;
  final double sodiumMg;
  final double totalCarbohydrate;
  final double dietaryFiber;
  final double sugarGrams;
  final double vitaminD;
  final double calciumMg;
  final double ironMg;
  final double potassiumMg;
  final double vitaminAMcg;
  final double vitaminCMg;

  const new({
    required this.calories,
    required this.protein,
    required this.totalFat,
    required this.saturatedFat,
    required this.transFat,
    required this.cholesterol,
    required this.sodiumMg,
    required this.totalCarbohydrate,
    required this.dietaryFiber,
    required this.sugarGrams,
    required this.vitaminD,
    required this.calciumMg,
    required this.ironMg,
    required this.potassiumMg,
    required this.vitaminAMcg,
    required this.vitaminCMg,
  });

  static double _toDouble(dynamic value) => ((value ?? 0) as num).toDouble();

  factory NutritionInfo.fromJson(Map<String, dynamic> json) {
    return NutritionInfo(
      calories: _toDouble(json['calories']),
      protein: _toDouble(json['protein']),
      totalFat: _toDouble(json['totalFat']),
      saturatedFat: _toDouble(json['saturatedFat']),
      transFat: _toDouble(json['transFat']),
      cholesterol: _toDouble(json['cholesterol']),
      sodiumMg: _toDouble(json['sodiumMg']),
      totalCarbohydrate: _toDouble(json['totalCarbohydrate']),
      dietaryFiber: _toDouble(json['dietaryFiber']),
      sugarGrams: _toDouble(json['sugarGrams']),
      vitaminD: _toDouble(json['vitaminD']),
      calciumMg: _toDouble(json['calciumMg']),
      ironMg: _toDouble(json['ironMg']),
      potassiumMg: _toDouble(json['potassiumMg']),
      vitaminAMcg: _toDouble(json['vitaminAMcg']),
      vitaminCMg: _toDouble(json['vitaminCMg']),
    );
  }
  
  factory NutritionInfo.zero() {

    return NutritionInfo(
      calories: 0,
      protein: 0,
      totalFat: 0,
      saturatedFat: 0,
      transFat: 0,
      cholesterol: 0,
      sodiumMg: 0,
      totalCarbohydrate: 0,
      dietaryFiber: 0,
      sugarGrams: 0,
      vitaminD: 0,
      calciumMg: 0,
      ironMg: 0,
      potassiumMg: 0,
      vitaminAMcg: 0,
      vitaminCMg: 0,
    );
  }

  NutritionInfo operator +(NutritionInfo other) {
    return NutritionInfo(
      calories: calories + other.calories,
      protein: protein + other.protein,
      totalFat: totalFat + other.totalFat,
      saturatedFat: saturatedFat + other.saturatedFat,
      transFat: transFat + other.transFat,
      cholesterol: cholesterol + other.cholesterol,
      sodiumMg: sodiumMg + other.sodiumMg,
      totalCarbohydrate: totalCarbohydrate + other.totalCarbohydrate,
      dietaryFiber: dietaryFiber + other.dietaryFiber,
      sugarGrams: sugarGrams + other.sugarGrams,
      vitaminD: vitaminD + other.vitaminD,
      calciumMg: calciumMg + other.calciumMg,
      ironMg: ironMg + other.ironMg,
      potassiumMg: potassiumMg + other.potassiumMg,
      vitaminAMcg: vitaminAMcg + other.vitaminAMcg,
      vitaminCMg: vitaminCMg + other.vitaminCMg,
    );
  }

  NutritionInfo operator -(NutritionInfo other) {
    return NutritionInfo(
      calories: calories - other.calories,
      protein: protein - other.protein,
      totalFat: totalFat - other.totalFat,
      saturatedFat: saturatedFat - other.saturatedFat,
      transFat: transFat - other.transFat,
      cholesterol: cholesterol - other.cholesterol,
      sodiumMg: sodiumMg - other.sodiumMg,
      totalCarbohydrate: totalCarbohydrate - other.totalCarbohydrate,
      dietaryFiber: dietaryFiber - other.dietaryFiber,
      sugarGrams: sugarGrams - other.sugarGrams,
      vitaminD: vitaminD - other.vitaminD,
      calciumMg: calciumMg - other.calciumMg,
      ironMg: ironMg - other.ironMg,
      potassiumMg: potassiumMg - other.potassiumMg,
      vitaminAMcg: vitaminAMcg - other.vitaminAMcg,
      vitaminCMg: vitaminCMg - other.vitaminCMg,
    );
  }


  double get _proteinKcal => protein * _calsPer1GProtein;
  double get _fatKcal => totalFat * _calsPer1GFat;
  double get _carbsKcal => totalCarbohydrate * _calsPer1GCarbs;
  
  double get _macroKcal => _proteinKcal + _fatKcal + _carbsKcal;

  double get proteinRatio => _macroKcal == 0 ? 0 : _proteinKcal / _macroKcal;
  double get fatRatio => _macroKcal == 0 ? 0 : _fatKcal / _macroKcal;
  double get carbsRatio => _macroKcal == 0 ? 0 : _carbsKcal / _macroKcal;
}