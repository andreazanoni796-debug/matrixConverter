Convertion=function(file_input, file_output){
  sparse_Mat=Matrix::readMM(file_input)
  dense_Mat=as.matrix(sparse_Mat)
  utils::write.csv(dense_Mat, file = file_output, row.names = FALSE)
  dimension=dim(dense_Mat)
  return(dimension)
}


run_docker_converter=function(cartella_locale, file_input_nome, file_output_nome) {
  percorso_assoluto=normalizePath(cartella_locale, mustWork = TRUE)
  input_container=paste0("/dati_condivisi/", file_input_nome)
  output_container=paste0("/dati_condivisi/", file_output_nome)

  comando_docker=sprintf(
    "docker run --rm -v \"%s\":/dati_condivisi convertitore-r \"%s\" \"%s\"",
    percorso_assoluto, input_container, output_container
  )

  cat("Avvio del container Docker...\n")
  system(comando_docker)
  cat("Processo completato. Controlla la cartella.\n")
}


devtools::document()
roxygen2::roxygenise()
devtools::check()
devtools::build()
devtools::build(binary = FALSE)
