data {
  int<lower=0> N; // number of observations
  int<lower=0,upper=1> y[N]; // binary outcome variable
  matrix[N,6] X; // matrix of predictor variables
  int idGame[N];
  int<lower=0> J;
}

parameters {
  vector[5] beta; // regression coefficients
  real beta1[J];
  real a[J];
  real mu_a;
  real<lower=0> sigma_a;
  real mu_1;
  real<lower=0> sigma_1;
  
}

//introducing an intercept and a slope that depends on the game played (random effects)
model {
  // Priors
  beta ~ normal(0, 10);
  a ~ normal(mu_a,sigma_a);
  beta1 ~ normal(mu_1,sigma_1);
  // Hyperprior
  mu_a ~ normal(0,100);
  sigma_a ~ normal(0,10);
  mu_1 ~ normal(0,100);
  sigma_1 ~ normal(0,10);
  // Likelihood
  for (i in 1:N) 
  y[i] ~ bernoulli_logit(a[idGame[i]]+X[i,1]*beta1[idGame[i]]+X[i,2:6] * beta);
}
