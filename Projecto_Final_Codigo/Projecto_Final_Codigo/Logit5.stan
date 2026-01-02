data {
  int<lower=0> J; //number of matches
  int<lower=0,upper=1> y[J]; // binary outcome variable
  matrix[J,2] X; // matrix of predictor variables
  int idGame[J];
}

parameters {
  real beta0[J];
  real beta1[J]; // regression coefficient associated to diffELO
  real beta2; //regression coefficient associated to diffpoints
  real<lower=0,upper=1> p[J];
  real<lower=0> sigma_p;
}


model{
  for (i in 1:J)
  {
     y[i] ~ bernoulli_logit(p);
  }
 for (i in 1:J)
 {
   p[i] ~ normal(beta0[idGame[i]] +X[,1] * beta1[idGame[i]]+X[,2]*beta2,sigma_p);
 }
//uninformative hyperprior
 beta0~normal(0,100);
 beta1~normal(0,100);
}

