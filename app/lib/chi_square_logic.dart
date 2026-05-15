double calculateChiSquare(List<double> observed, List<double> expected) {
  double chi = 0;

  for (int i = 0; i < observed.length; i++) {
    chi += ((observed[i] - expected[i]) * (observed[i] - expected[i])) / expected[i];
  }

  return chi;
}

String getResult(double chiValue, double tableValue) {
  if (chiValue < tableValue) {
    return "Accept H₀ (Fair)";
  } else {
    return "Reject H₀ (Not Fair)";
  }
}