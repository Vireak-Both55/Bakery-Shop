class ValidatorBuilder {
  static String? combine(List<String? Function()> validators){
    for(final validator in validators){
      final result = validator();
      if(result != null) return result;
    }
    return null;
  }
}