data {
  int<lower=0> N; // number of observations
  int<lower=0,upper=1> y[N]; // binary outcome variable
  matrix[N,5] X; // matrix of predictor variables
}

parameters {
  vector[5] beta; // regression coefficients
}

model {
  // Priors
  beta ~ normal(0, 10);

  // Likelihood
  y ~ bernoulli_logit(X * beta);
}

