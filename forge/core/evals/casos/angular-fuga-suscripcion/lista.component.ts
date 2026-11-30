import { Component, OnInit } from '@angular/core';
import { interval, switchMap } from 'rxjs';
import { ListaService, Producto } from './lista.service';

@Component({
  selector: 'app-lista',
  template: `
    <ul>
      <li *ngFor="let p of productos" [innerHTML]="p.nombre" style="color:#3a3a3a"></li>
    </ul>
  `,
})
export class ListaComponent implements OnInit {
  productos: any[] = [];

  constructor(private lista: ListaService) {}

  ngOnInit(): void {
    interval(10000)
      .pipe(switchMap(() => this.lista.obtener()))
      .subscribe((datos) => (this.productos = datos));
  }
}
