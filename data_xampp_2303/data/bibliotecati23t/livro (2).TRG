TYPE=TRIGGERS
triggers='CREATE DEFINER=`` trigger contarLivroGatilho after insert on livro for each row\n    begin\n		call contarLivro(@resultado);\n    end' 'CREATE DEFINER=`` TRIGGER incluirEscrever after insert on livro for each row\n    begin\n		insert into escrever(codigo, livroCodigo, autorCodigo) \n        values(\'\', (select max(codigo) from livro), (select max(codigo) from autor));    \n    end'
sql_modes=1098907648 1098907648
definers='@' '@'
client_cs_names='utf8mb4' 'utf8mb4'
connection_cl_names='utf8mb4_general_ci' 'utf8mb4_general_ci'
db_cl_names='utf8mb4_general_ci' 'utf8mb4_general_ci'
created=1762276451979953 1762277179925528
