mkdir tmp
pushd tmp/

ngdbuild ../rx_fifo.edn
netgen -ofmt verilog -sim rx_fifo.ngd

ngdbuild ../tx_fifo.edn
netgen -ofmt verilog -sim tx_fifo.ngd

ngdbuild ../rx_status_fifo.edn
netgen -ofmt verilog -sim rx_status_fifo.ngd

ngdbuild ../tx_csum_fifo.edn
netgen -ofmt verilog -sim tx_csum_fifo.ngd

popd

mkdir fifo_sim_models/
pushd fifo_sim_models/
cp ../tmp/*.v .

popd

rm -r tmp/

