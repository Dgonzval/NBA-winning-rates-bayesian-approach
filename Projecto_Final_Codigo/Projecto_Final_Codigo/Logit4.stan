data {
  int<lower=0> N; // number of observations
  int<lower=0,upper=1> y[N]; // binary outcome variable
  matrix[N,1] X; // matrix of predictor variables
   
}

parameters {
  real mu_p;
  real<lower=0> sigma_p;
  vector[1] beta; // regression coefficients for 5 covariates
  real<lower=0,upper=1> p[N];
  real<lower = -1, upper = 1> alpha;
  real beta0;
}

model {
  // Priors
  beta0 ~ normal(0,100);
  // Hyperprior uninformative
  // Likelihood
  p[1] ~ normal(mu_p,sigma_p);
  for (i in 2:N) 
  p[i] ~ normal(beta0 + X[i,1:1] * beta + p[i-1] * alpha, sigma_p);
}

generated quantities {
  int<lower=0,upper=1> y_pred[N]; // Predicted outcomes
  for (i in 1:N) {
    y_pred[i] = bernoulli_rng(p[i]);
  }
}
